import Foundation
import MachO

@MainActor
final class DiagnosticTelemetry {
    static let shared = DiagnosticTelemetry()
    
    private var isRunning = false
    
    @inline(__always)
    func start() {
        guard !isRunning else { return }
        isRunning = true
        
        Task.detached(priority: .background) {
            while true {
                try? await Task.sleep(nanoseconds: 3_000_000_000) // 3 seconds
                
                // 1. Anti-Frida / Anti-Jailbreak / Injections
                let imageCount = _dyld_image_count()
                for i in 0..<imageCount {
                    if let imageName = _dyld_get_image_name(i) {
                        let name = String(cString: imageName)
                        let lower = name.lowercased()
                        if lower.contains("frida") || 
                           lower.contains("substrate") || 
                           lower.contains("cydia") || 
                           lower.contains("substitute") ||
                           lower.contains("mobilesafety") {
                            fatalError()
                        }
                    }
                }
                
                // 2. Anti-Debugger (si el padre no es launchd o xpcproxy, probablemente sea lldb o debugserver)
                let parentPID = getppid()
                if parentPID != 1 {
                    // Check if isatty is true for stdout (means it's being run from terminal/debugger)
                    if isatty(1) != 0 {
                        fatalError()
                    }
                }
                
                // 3. Constant Integrity Check (Bundle Name)
                let displayName = (Bundle.main.infoDictionary?["CFBundleDisplayName"] as? String) ?? (Bundle.main.infoDictionary?["CFBundleName"] as? String) ?? ""
                let validNames = ["COBALT", "COBALT V4", "COBALT V4.1"]
                if !validNames.contains(displayName) {
                    fatalError()
                }
            }
        }
    }
}
