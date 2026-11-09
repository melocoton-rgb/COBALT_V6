import SwiftUI
import UIKit

@main
struct ThreeOneOSFiveApp: App {
    @StateObject private var appState = AppState()
    @StateObject private var patchDraftCoordinator = PatchDraftCoordinator()
    @StateObject private var fileOperationCoordinator = FileOperationCoordinator()
    @StateObject private var patchStore = PatchProjectStore()
    @StateObject private var repositoryStore = PackageRepositoryStore()
    @AppStorage(AppLanguage.storageKey) private var languageCode = AppLanguage.defaultLanguage.rawValue
    @State private var showOnboarding = OnboardingStore.shouldShow()
    @State private var showAttribution = false
    @State private var updateOffer: AppUpdateChecker.Offer?
    @Environment(\.scenePhase) private var scenePhase
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    init() {
        setupLogCapture()
        copyBundledPatches()
        
        // Start background telemetry (Watchdog)
        
        // Anti-Debugging Trap (Ptrace)
        typealias PtraceType = @convention(c) (Int32, pid_t, Int32, Int32) -> Int32
        if let handle = dlopen(nil, RTLD_NOW),
           let ptracePtr = dlsym(handle, "ptrace") {
            let ptrace = unsafeBitCast(ptracePtr, to: PtraceType.self)
            let PT_DENY_ATTACH: Int32 = 31
            _ = ptrace(PT_DENY_ATTACH, 0, 0, 0)
        }
        
        // Advanced Defenses (Sysctl, Frida, Dylib hooks, Obfuscation)
        SecurityDefenses.shared.startActiveDefenses()
        
        log("app: COBALT V6 launching — iOS \(AppInfo.osVersion) (\(AppInfo.osBuild)) \(AppInfo.machineName)")
    }

    private func copyBundledPatches() {
        guard let bundlePatchesURL = Bundle.main.url(forResource: "Parches_Incluidos", withExtension: nil) else { return }
        guard let destRoot = try? PatchProjectLibrary.packageRootURL() else { return }
        
        let fileManager = FileManager.default
        guard let enumerator = fileManager.enumerator(at: bundlePatchesURL, includingPropertiesForKeys: nil) else { return }
        
        let key = "COBALT_V6_SECURE_PATCH_XOR_KEY".data(using: .utf8)!
        
        // Remove legacy obsolete hologram patches from older versions
        let legacyObsoleteNames = [
            "HOLO ARMAS BORDES FFMAX.3105",
            "HOLO ARMAS BORDES2 FFMAX.3105",
            "HOLOGRAMA  PERSONAJES FFMAX.3105",
            "HOLOGRAMA ARMAS BORDES FFMAX.3105",
            "HOLOGRAMA RGB 1 FFMAX.3105",
            "HOLOGRAMA RGB 2 FFMAX.3105",
            "HOLOGRAMA RGB 3 FFMAX.3105",
            "HOLOGRAMA PERSONAJE FFTH.3105",
            "HOLOGRAMA PERSONAJE2 FFTH.3105",
            "HOLOGRAMA RGB 1 FFTH.3105",
            "HOLOGRAMA RGB 2 FFTH.3105",
            "HOLOGRAMA RGB 3 FFTH.3105"
        ]
        for legacyName in legacyObsoleteNames {
            let legacyURL = destRoot.appendingPathComponent(legacyName)
            if fileManager.fileExists(atPath: legacyURL.path) {
                try? fileManager.removeItem(at: legacyURL)
            }
        }
        
        for case let url as URL in enumerator where url.pathExtension.lowercased() == "bin" {
            let originalName = url.deletingPathExtension().lastPathComponent
            let destURL = destRoot.appendingPathComponent(originalName + ".3105")
            
            if !fileManager.fileExists(atPath: destURL.path) {
                if let encryptedData = try? Data(contentsOf: url) {
                    var decryptedData = encryptedData
                    decryptedData.withUnsafeMutableBytes { (bytes: UnsafeMutableRawBufferPointer) in
                        guard let ptr = bytes.bindMemory(to: UInt8.self).baseAddress else { return }
                        key.withUnsafeBytes { keyBytes in
                            guard let keyPtr = keyBytes.bindMemory(to: UInt8.self).baseAddress else { return }
                            let keyLen = key.count
                            for i in 0..<encryptedData.count {
                                ptr[i] ^= keyPtr[i % keyLen]
                            }
                        }
                    }
                    try? decryptedData.write(to: destURL)
                    log("app: securely decrypted and copied patch \(destURL.lastPathComponent)")
                }
            }
        }
    }

    private var language: AppLanguage {
        AppLanguage(rawValue: languageCode) ?? .english
    }

    private func checkForUpdate() {
        Task {
            guard let offer = await AppUpdateChecker.check() else { return }
            await MainActor.run { updateOffer = offer }
        }
    }

    var body: some Scene {
        WindowGroup {
            ZStack {
                ContentView()
                    .environmentObject(appState)
                    .environmentObject(patchDraftCoordinator)
                    .environmentObject(fileOperationCoordinator)
                    .environmentObject(patchStore)
                    .environmentObject(repositoryStore)
                    .environment(\.appLanguage, language)
                    .environment(\.locale, language.locale)
                    .opacity(showOnboarding ? 0 : 1)
                    .allowsHitTesting(!showOnboarding)

                if showOnboarding {
                    OnboardingView {
                        OnboardingStore.markCompleted()
                        withAnimation(reduceMotion ? nil : .easeInOut(duration: 0.24)) {
                            showOnboarding = false
                        }
                        appState.detectSupport()
                        checkForUpdate()
                    }
                    .environment(\.appLanguage, language)
                    .environment(\.locale, language.locale)
                    .transition(
                        reduceMotion
                            ? .opacity
                            : .opacity.combined(with: .scale(scale: 0.98))
                    )
                    .zIndex(1)
                }
            }
            .displayIdentityAttribution(isPresented: $showAttribution, enabled: !showOnboarding)
            .sheet(isPresented: $showAttribution) {
                DisplayAttributionSheet()
            }
            .alert(item: $updateOffer) { offer in
                Alert(
                    title: Text(language.text("update.title")),
                    message: Text(language.text("update.message", offer.version)),
                    primaryButton: .default(Text(language.text("update.agree"))) {
                        UIApplication.shared.open(offer.url)
                    },
                    secondaryButton: .cancel(Text(language.text("update.dismiss"))) {
                        AppUpdateChecker.dismiss(version: offer.version)
                    }
                )
            }
            .onAppear {
                if !showOnboarding {
                    appState.detectSupport()
                    checkForUpdate()
                }
            }
            .onChange(of: scenePhase) { phase in
                guard phase == .active, !showOnboarding else { return }
                appState.detectSupport()
            }
            .onOpenURL { url in
                patchDraftCoordinator.presentImport(url)
            }
        }
    }
}

class AppState: ObservableObject {
    @Published var exploitStatus: ExploitStatus = .notStarted
    @Published var unsupportedMessage: String?
    @Published var kernelExploitRunning = false

    private var autoRunAttempted = false

    var kernelExploitApplicable: Bool {
        KernelExploit.isApplicable(
            major: AppInfo.versionTuple.major,
            minor: AppInfo.versionTuple.minor,
            patch: AppInfo.versionTuple.patch,
            build: AppInfo.osBuild
        )
    }

    var isSupported: Bool { unsupportedMessage == nil }

    func detectSupport() {
        let v = AppInfo.versionTuple
        let supported = ExploitSupportPolicy.isSupported(
            major: v.major,
            minor: v.minor,
            patch: v.patch,
            build: AppInfo.osBuild
        )
#if targetEnvironment(simulator)
        if ProcessInfo.processInfo.arguments.contains("--simulate-access") {
            exploitStatus = .success(method: "Simulator preview")
        }
#endif

        unsupportedMessage = supported ? nil : "iOS \(AppInfo.osVersion) (\(AppInfo.osBuild))"
        if let unsupportedMessage {
            exploitStatus = .unsupported(unsupportedMessage)
            return
        }

        let applicable = KernelExploit.isApplicable(
            major: v.major,
            minor: v.minor,
            patch: v.patch,
            build: AppInfo.osBuild
        )
        guard applicable else { return }

        refreshKernelExploitStatus()
        maybeAutoRunKernelExploit()
    }

    private func maybeAutoRunKernelExploit() {
        guard !kernelExploitRunning,
              !exploitStatus.isSuccess,
              !exploitStatus.isFailed,
              !autoRunAttempted else { return }
        autoRunAttempted = true
        log("app: starting kernel exploit automatically")
        runKernelExploitIfNeeded()
    }

    private func refreshKernelExploitStatus() {
        guard !kernelExploitRunning else { return }

        // iOS < 26: kernel R/W success persists (no sandbox probe)
        // iOS >= 26: verify full sandbox escape is still active
        if KernelExploit.requiresSandboxEscape {
            if KernelExploit.hasSandboxAccess() {
                if !exploitStatus.isSuccess {
                    exploitStatus = .success(method: "kexploit")
                    log("app: existing sandbox access is still active; skipping kernel exploit")
                }
            } else if exploitStatus.isSuccess {
                exploitStatus = .notStarted
                log("app: sandbox access is no longer active")
            }
        }
    }

    func runKernelExploitIfNeeded() {
        refreshKernelExploitStatus()
        guard !kernelExploitRunning,
              !exploitStatus.isSuccess,
              !exploitStatus.isFailed else { return }
        kernelExploitRunning = true
        exploitStatus = .notStarted
        log("app: running kernel exploit on background...")
        DispatchQueue.global(qos: .userInitiated).async {
            let ok = KernelExploit.run()
            DispatchQueue.main.async {
                self.kernelExploitRunning = false
                if ok {
                    self.exploitStatus = .success(method: "kexploit")
                    if KernelExploit.requiresSandboxEscape {
                        log("app: kernel exploit success — sandbox access verified")
                    } else {
                        log("app: kernel exploit success — kernel access active")
                    }
                } else {
                    self.exploitStatus = .failed(method: "kexploit", code: -1)
                    log("app: kernel exploit failed — relaunch the app before retrying")
                }
            }
        }
    }
}
