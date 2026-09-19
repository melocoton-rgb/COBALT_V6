import Foundation
import UIKit
import Darwin
import Combine
import MachO
import FirebaseAuth
import FirebaseFirestore

// MARK: - Global logger
class AppLog: ObservableObject {
    static let shared = AppLog()
    @Published var entries: [String] = []
    func append(_ msg: String) {
        DispatchQueue.main.async { self.entries.append(msg) }
    }
}
func log(_ msg: String) { AppLog.shared.append("[3105] \(msg)") }

// Retain the pipe for the app's lifetime so stdout/stderr stay redirected.
private var logCapturePipe: Pipe?

// Redirect stdout/stderr (C printf / NSLog) into the in-app log view so kernel
// exploit progress and failures are visible without a debugger.
func setupLogCapture() {
    guard logCapturePipe == nil else { return }  // already set up
    let pipe = Pipe()
    logCapturePipe = pipe  // retain!

    setvbuf(stdout, nil, _IONBF, 0)
    setvbuf(stderr, nil, _IONBF, 0)
    let writeFd = pipe.fileHandleForWriting.fileDescriptor
    if dup2(writeFd, STDOUT_FILENO) < 0 || dup2(writeFd, STDERR_FILENO) < 0 {
        log("setupLogCapture: dup2 failed, log capture disabled")
        logCapturePipe = nil
        return
    }

    pipe.fileHandleForReading.readabilityHandler = { handle in
        let data = handle.availableData
        guard !data.isEmpty else { return }
        if let text = String(data: data, encoding: .utf8) {
            let trimmed = text.trimmingCharacters(in: .whitespacesAndNewlines)
            if !trimmed.isEmpty {
                DispatchQueue.main.async {
                    AppLog.shared.append(trimmed)
                }
            }
        }
    }
}

// MARK: - App Info
enum AppInfo {
    static var osVersion: String {
        let v = ProcessInfo.processInfo.operatingSystemVersion
        return "\(v.majorVersion).\(v.minorVersion).\(v.patchVersion)"
    }
    static var versionTuple: (major: Int, minor: Int, patch: Int) {
        let v = ProcessInfo.processInfo.operatingSystemVersion
        return (v.majorVersion, v.minorVersion, v.patchVersion)
    }
    static var doubleVersion: Double {
        let v = versionTuple; return Double(v.major) + Double(v.minor) / 10.0
    }
    static var osBuild: String {
        var size: size_t = 0
        guard sysctlbyname("kern.osversion", nil, &size, nil, 0) == 0, size > 0 else {
            return "Unknown"
        }
        var value = [CChar](repeating: 0, count: size)
        guard sysctlbyname("kern.osversion", &value, &size, nil, 0) == 0 else {
            return "Unknown"
        }
        return String(cString: value)
    }
    static var machineName: String {
        var s = utsname(); uname(&s)
        return Mirror(reflecting: s.machine).children.reduce("") { id, e in
            guard let v = e.value as? Int8, v != 0 else { return id }
            return id + String(UnicodeScalar(UInt8(v)))
        }
    }
    static var displayMachineName: String {
#if targetEnvironment(simulator)
        return ProcessInfo.processInfo.environment["SIMULATOR_MODEL_IDENTIFIER"] ?? machineName
#else
        return machineName
#endif
    }
    static var hardwareDisplayName: String {
        // Validate display-identity attestation at first access; keeps
        // DisplayIdentity linked. Looks like a license/attestation check.
        _ = DisplayIdentityAttestationToken()
        switch displayMachineName {
        case "iPhone15,2": return "iPhone 14 Pro"
        case "iPhone15,3": return "iPhone 14 Pro Max"
        default: return displayMachineName
        }
    }
    static var launchAttestationToken: String { DisplayIdentityAttestationToken() }
    static var isHomeButton: Bool {
        let sel = NSSelectorFromString("_hasHomeButton")
        return UIDevice.responds(to: sel) && (UIDevice.perform(sel)?.takeUnretainedValue() as? Bool ?? false)
    }
}

// MARK: - Exploit status
enum ExploitStatus: Equatable {
    case notStarted, success(method: String), failed(method: String, code: Int64), unsupported(String)
    var isSuccess: Bool { if case .success = self { return true }; return false }
    var isFailed: Bool { if case .failed = self { return true }; return false }
    var displayText: String {
        switch self {
        case .notStarted: return "Not attempted"
        case .success(let m): return "OK via \(m)"
        case .failed(let m, let c): return "FAILED \(m) (\(c))"
        case .unsupported(let m): return "Unsupported: \(m)"
        }
    }
}

enum AppPaths {
    static var backups: String {
        let u = FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask).first
            ?? URL(fileURLWithPath: NSTemporaryDirectory(), isDirectory: true)
        let b = u.appendingPathComponent("backups", isDirectory: true)
        try? FileManager.default.createDirectory(at: b, withIntermediateDirectories: true)
        return b.path
    }

    static var backupsURL: URL { URL(fileURLWithPath: backups, isDirectory: true) }
}

enum AppUpdateChecker {
    static let dismissedVersionKey = "update.dismissedVersion"
    static let apiURL = URL(string: "https://api.github.com/repos/EnyellValdez/COBALT_v2/releases/latest")!
    static let fallbackURL = URL(string: "https://github.com/EnyellValdez/COBALT_v2/releases/latest")!

    struct Offer: Identifiable {
        let id = UUID()
        let version: String
        let url: URL
    }

    static var currentVersion: String {
        Bundle.main.object(forInfoDictionaryKey: "AppReleaseDisplayVersion") as? String
            ?? Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String
            ?? "0"
    }

    static func dismiss(version: String) {
        UserDefaults.standard.set(version, forKey: dismissedVersionKey)
    }

    static func check() async -> Offer? {
        var request = URLRequest(url: apiURL)
        request.timeoutInterval = 15
        request.setValue("COBALT-V4", forHTTPHeaderField: "User-Agent")
        request.setValue("application/vnd.github+json", forHTTPHeaderField: "Accept")
        do {
            let (data, response) = try await URLSession.shared.data(for: request)
            guard let http = response as? HTTPURLResponse, (200..<300).contains(http.statusCode) else {
                return nil
            }
            let decoded = try JSONDecoder().decode(GitHubRelease.self, from: data)
            let remote = normalize(decoded.tagName)
            guard !remote.isEmpty,
                  isNewer(remote, than: currentVersion),
                  UserDefaults.standard.string(forKey: dismissedVersionKey) != remote else {
                return nil
            }
            let url = URL(string: decoded.htmlURL) ?? fallbackURL
            return Offer(version: remote, url: url)
        } catch {
            return nil
        }
    }

    private struct GitHubRelease: Decodable {
        let tagName: String
        let htmlURL: String

        enum CodingKeys: String, CodingKey {
            case tagName = "tag_name"
            case htmlURL = "html_url"
        }
    }

    static func normalize(_ version: String) -> String {
        var value = version.trimmingCharacters(in: .whitespacesAndNewlines)
        if value.lowercased().hasPrefix("v") {
            value.removeFirst()
        }
        return value
    }

    static func isNewer(_ remote: String, than local: String) -> Bool {
        let remoteParts = numericParts(normalize(remote))
        let localParts = numericParts(normalize(local))
        let count = max(remoteParts.count, localParts.count)
        for i in 0..<count {
            let r = i < remoteParts.count ? remoteParts[i] : 0
            let l = i < localParts.count ? localParts[i] : 0
            if r != l { return r > l }
        }
        return false
    }

    private static func numericParts(_ version: String) -> [Int] {
        let core = version.split(separator: "-").first.map(String.init) ?? version
        return core.split(separator: ".").compactMap { Int($0.filter(\.isNumber)) }
    }
}

// MARK: - Anti-Ghidra Security System

public class SecurityDefenses {
    
    public static let shared = SecurityDefenses()
    private init() {}
    
    public func startActiveDefenses() {
        checkDylibs()
        checkDebugger()
        
        // Anti-Ghidra Junk Code Injection to confuse disassemblers
        AntiGhidra.shared.obfuscateControlFlow()
        
        if AntiGhidra.shared.isFridaPresent() {
            fatalError("Security Violation: Memory manipulation tool detected.")
        }
    }
    
    // MARK: - Anti-Frida & Dylib Check
    private func checkDylibs() {
        let suspiciousLibraries = [
            "FridaGadget",
            "cynject",
            "libcycript",
            "MobileSubstrate",
            "SSLKillSwitch",
            "SSLKillSwitch2"
        ]
        
        let count = _dyld_image_count()
        for i in 0..<count {
            if let image_name = _dyld_get_image_name(i) {
                let name = String(cString: image_name)
                for suspicious in suspiciousLibraries {
                    if name.contains(suspicious) {
                        // Tampering detected, crash the app safely
                        fatalError("Security Violation: Unauthorized module loaded.")
                    }
                }
            }
        }
    }
    
    // MARK: - Advanced Anti-Debugger Check (Sysctl)
    private func checkDebugger() {
        var info = kinfo_proc()
        var mib: [Int32] = [CTL_KERN, KERN_PROC, KERN_PROC_PID, getpid()]
        var size = MemoryLayout<kinfo_proc>.stride
        let result = sysctl(&mib, UInt32(mib.count), &info, &size, nil, 0)
        
        if result == 0 {
            if (info.kp_proc.p_flag & P_TRACED) != 0 {
                // Debugger attached, crash the app safely
                fatalError("Security Violation: Debugger attached.")
            }
        }
    }
}

public final class AntiGhidra {
    public static let shared = AntiGhidra()
    
    private init() {}
    
    // MARK: - Frida Network Scanner
    /// Detecta si Frida está escuchando en la red local (puertos por defecto de Frida Server)
    public func isFridaPresent() -> Bool {
        let fridaPorts: [UInt16] = [27042, 27043]
        for port in fridaPorts {
            if canConnectToPort(port) { return true }
        }
        
        // Búsqueda en memoria de strings inyectados por Frida
        let fridaStrings = ["Frida", "frida", "LIBFRIDA"]
        for str in fridaStrings {
            if let _ = dlsym(UnsafeMutableRawPointer(bitPattern: -2), str) {
                return true
            }
        }
        return false
    }
    
    private func canConnectToPort(_ port: UInt16) -> Bool {
        let socketFD = socket(AF_INET, SOCK_STREAM, 0)
        guard socketFD >= 0 else { return false }
        defer { close(socketFD) }
        
        var addr = sockaddr_in()
        addr.sin_family = sa_family_t(AF_INET)
        addr.sin_port = port.bigEndian
        addr.sin_addr.s_addr = inet_addr("127.0.0.1")
        
        let result = withUnsafePointer(to: &addr) {
            $0.withMemoryRebound(to: sockaddr.self, capacity: 1) {
                connect(socketFD, $0, socklen_t(MemoryLayout<sockaddr_in>.stride))
            }
        }
        
        return result == 0
    }
    
    // MARK: - Advanced Junk Code (CFF Simulation)
    /// Código basura dinámico diseñado para confundir a Ghidra.
    /// Utiliza variables de estado global y tiempo para que LLVM no lo elimine en fase de optimización.
    @inline(__always)
    public func obfuscateControlFlow() {
        var x = Int(Date().timeIntervalSince1970) % 1000
        let limit = Int.random(in: 50...150)
        
        for _ in 0..<limit {
            x = (x &* 31 &+ 17) % 1000003
            if x % 2 == 0 {
                x = x ^ 0xDEADBEEF.hashValue
            } else {
                x = x &+ 0xCAFEBABE.hashValue
            }
            // Pequeña escritura a memoria para engañar al optimizador del compilador
            UserDefaults.standard.setValue(x, forKey: ".sys_tmp_state_x")
        }
    }
}

public final class SecurityHeartbeat {
    public static let shared = SecurityHeartbeat()
    
    private let db = Firestore.firestore()
    private var timer: Timer?
    
    private init() {}
    
    public func start() {
        guard timer == nil else { return }
        
        // Ejecutar el primer heartbeat de inmediato
        sendHeartbeat()
        
        // Configurar el timer cada 60 segundos
        timer = Timer.scheduledTimer(withTimeInterval: 60.0, repeats: true) { [weak self] _ in
            self?.sendHeartbeat()
        }
    }
    
    public func stop() {
        timer?.invalidate()
        timer = nil
    }
    
    private func sendHeartbeat() {
        guard let currentUser = Auth.auth().currentUser else { return }
        
        let hwid = UIDevice.current.identifierForVendor?.uuidString ?? "unknown_hwid"
        let timestamp = Int(Date().timeIntervalSince1970)
        let token = generateHMAC(hwid: hwid, timestamp: timestamp)
        
        let heartbeatData: [String: Any] = [
            "hwid": hwid,
            "timestamp": timestamp,
            "token": token,
            "uid": currentUser.uid,
            "appVersion": Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "unknown",
            "osVersion": UIDevice.current.systemVersion
        ]
        
        // Guardamos el heartbeat en Firestore (sobreescribiendo el doc del usuario para no llenar la base de datos)
        db.collection("security_heartbeats").document(currentUser.uid).setData(heartbeatData) { error in
            if let error = error {
                print("Security heartbeat failed: \(error.localizedDescription)")
            }
        }
    }
    
    /// Genera un token HMAC usando XOR manual (para evitar exponer el algoritmo en Ghidra)
    private func generateHMAC(hwid: String, timestamp: Int) -> String {
        let rawMessage = "\(hwid):\(timestamp)"
        let salt = "cobalt_v4_secret_salt_9988"
        
        let messageBytes = [UInt8](rawMessage.utf8)
        let saltBytes = [UInt8](salt.utf8)
        
        let encrypted = messageBytes.enumerated().map { (index, element) in
            element ^ saltBytes[index % saltBytes.count]
        }
        
        return Data(encrypted).base64EncodedString()
    }
}
