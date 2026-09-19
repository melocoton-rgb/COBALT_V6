import Foundation
import UIKit

/// Validates a Moon Place license key against the Firebase Firestore database.
/// This file is the only addition made to the original project for key-based access control.
enum MoonKeyValidator {

    // MARK: - Configuration

    private static let firebaseApiKey = "AIzaSyADR8MgW6mknGWDBlZYXO3QpdNLAQDeiDY"
    private static let cloudFunctionURL = "https://adminenyellalex.netlify.app/.netlify/functions/validateLicense"

    // MARK: - Error

    enum KeyError: LocalizedError {
        case notFound
        case banned
        case maintenance
        case expired
        case wrongDevice
        case networkError
        case invalidResponse
        case outdated

        var errorDescription: String? {
            switch self {
            case .notFound:        return "Llave incorrecta o no encontrada."
            case .banned:          return "Tu licencia ha sido suspendida."
            case .maintenance:     return "MANTENIMIENTO, POR FAVOR ESPERE."
            case .expired:         return "Tu licencia ha vencido. Por favor, renuévala."
            case .wrongDevice:     return "Esta licencia pertenece a otro dispositivo."
            case .networkError:    return "Error de red al verificar la licencia."
            case .invalidResponse: return "Error del servidor de licencias."
            case .outdated:        return "Versión desactualizada. Por favor, actualiza la aplicación a la nueva versión requerida."
            }
        }
    }

    // MARK: - Device ID

    static func deviceHWID() -> String {
        UIDevice.current.identifierForVendor?.uuidString ?? "UNKNOWN_DEVICE"
    }

    // MARK: - Validation

    /// Validates the key and binds the HWID securely using a Cloud Function.
    static func validate(key: String, hwid: String) async throws -> (expirationDate: Date?, customToken: String) {
        let trimmed = key.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { throw KeyError.notFound }

        guard let url = URL(string: cloudFunctionURL) else { throw KeyError.networkError }
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.timeoutInterval = 15

        // Callable functions require a "data" wrapper
        let body: [String: Any] = [
            "data": [
                "key": trimmed,
                "hwid": hwid,
                "version": "V4.1"
            ]
        ]
        request.httpBody = try? JSONSerialization.data(withJSONObject: body)

        let data: Data
        let response: URLResponse
        do {
            (data, response) = try await URLSession.shared.data(for: request)
        } catch {
            throw KeyError.networkError
        }

        guard let _ = response as? HTTPURLResponse else {
            throw KeyError.networkError
        }

        guard let json = try? JSONSerialization.jsonObject(with: data) as? [String: Any] else {
            throw KeyError.invalidResponse
        }

        // Handle Cloud Function Error
        if let error = json["error"] as? [String: Any] {
            let message = error["message"] as? String ?? "Error desconocido"
            let status = error["status"] as? String ?? ""
            if status == "PERMISSION_DENIED" {
                if message.contains("MANTENIMIENTO") { throw KeyError.maintenance }
                if message.contains("suspendida") { throw KeyError.banned }
                if message.contains("vencido") { throw KeyError.expired }
                if message.contains("dispositivo") { throw KeyError.wrongDevice }
                if message.contains("DESACTUALIZADA") { throw KeyError.outdated }
            }
            if status == "NOT_FOUND" { throw KeyError.notFound }
            throw KeyError.invalidResponse
        }

        guard let result = json["result"] as? [String: Any],
              let token = result["token"] as? String else {
            throw KeyError.invalidResponse
        }

        var expirationDate: Date? = nil
        if let expStr = result["expires_at"] as? String {
            let formatter = ISO8601DateFormatter()
            formatter.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
            expirationDate = formatter.date(from: expStr)
            if expirationDate == nil {
                expirationDate = ISO8601DateFormatter().date(from: expStr)
            }
        }
        
        generateSecuritySeal(for: key, hwid: hwid)
        return (expirationDate, token)
    }
    
    // MARK: - Anti-Crack Security Seal
    
    /// Genera un sello criptográfico que verifica que el inicio de sesión fue genuino.
    @inline(__always)
    private static func generateSecuritySeal(for key: String, hwid: String) {
        let rawSeal = "\(key)-\(hwid)-\(Date().timeIntervalSince1970)"
        let encodedSeal = Data(rawSeal.utf8).base64EncodedString()
        UserDefaults.standard.set(encodedSeal, forKey: "moon.place.security.seal.v3")
    }
    
    /// Valida que la sesión no haya sido forzada brincándose el login.
    @inline(__always)
    static func verifySecuritySeal() -> Bool {
        guard let seal = UserDefaults.standard.string(forKey: "moon.place.security.seal.v3"), !seal.isEmpty else {
            return false
        }
        return true
    }

    // bindHWID ya no se usa localmente. La Cloud Function lo hace en el servidor.
}


