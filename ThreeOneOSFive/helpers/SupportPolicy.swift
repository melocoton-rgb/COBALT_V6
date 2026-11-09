import Foundation
import UIKit

enum ExploitSupportPolicy {
    static let verifiedIOS17Range = "17.0–17.7.x"
    static let verifiedIOS18Range = "18.0–18.7.1"
    static let verifiedIOS26Range = "26.0–26.6.1"
    static let maximumSupportedVersion = "26.6.1"

    static func supportsKernelExploit(major: Int, minor: Int, patch: Int) -> Bool {
        guard minor >= 0, patch >= 0 else { return false }

        if major == 17 {
            return minor <= 7
        }

        if major == 18 {
            return minor < 7 || (minor == 7 && patch <= 1)
        }

        return false
    }

    static func isSupported(major: Int, minor: Int, patch: Int, build: String) -> Bool {
        if supportsKernelExploit(major: major, minor: minor, patch: patch) {
            return true
        }

        if major == 26 {
            guard minor >= 0, patch >= 0 else { return false }
            return minor < 6 || (minor == 6 && patch <= 1)
        }

        // COBALT V6 upper limit is iOS 26.6.1. All higher versions (including iOS 27) are strictly unsupported.
        return false
    }

    struct SystemCompatibilityResult {
        let isCompatible: Bool
        let isVerifiable: Bool
        let major: Int
        let minor: Int
        let patch: Int
        let build: String
        let formattedVersion: String
        let statusTitle: String
        let statusMessage: String
        let maximumSupported: String
    }

    static func evaluateDeviceCompatibility() -> SystemCompatibilityResult {
        let v = ProcessInfo.processInfo.operatingSystemVersion
        let major = v.majorVersion
        let minor = v.minorVersion
        let patch = v.patchVersion
        let build = AppInfo.osBuild

        let isVerifiable = major > 0
        let formatted = "iOS \(major).\(minor).\(patch)"
        let maximumSupported = "iOS 26.6.1"

        guard isVerifiable else {
            return SystemCompatibilityResult(
                isCompatible: false,
                isVerifiable: false,
                major: major,
                minor: minor,
                patch: patch,
                build: build,
                formattedVersion: formatted,
                statusTitle: "No verificado",
                statusMessage: "No fue posible verificar automáticamente la versión del sistema operativo.",
                maximumSupported: maximumSupported
            )
        }

        let compatible = isSupported(major: major, minor: minor, patch: patch, build: build)
        let title = compatible ? "Compatible" : "No compatible"
        let msg = compatible
            ? "Tu versión de iOS es compatible con COBALT V6."
            : "Tu versión de iOS no es compatible con COBALT V6."

        return SystemCompatibilityResult(
            isCompatible: compatible,
            isVerifiable: true,
            major: major,
            minor: minor,
            patch: patch,
            build: build,
            formattedVersion: formatted,
            statusTitle: title,
            statusMessage: msg,
            maximumSupported: maximumSupported
        )
    }
}
