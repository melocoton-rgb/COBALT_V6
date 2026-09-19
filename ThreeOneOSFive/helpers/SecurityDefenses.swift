import Foundation
import MachO
import UIKit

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
