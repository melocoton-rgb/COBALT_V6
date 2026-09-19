import Foundation
import FirebaseAuth
import FirebaseFirestore
import UIKit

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
                // Si la red falla reiteradamente o hay un bloqueo, podríamos cerrar sesión aquí.
                // Por ahora, solo registramos el fallo para no crashear a usuarios con mal internet.
            }
        }
    }
    
    /// Genera un token HMAC usando XOR manual (para evitar exponer el algoritmo en Ghidra)
    private func generateHMAC(hwid: String, timestamp: Int) -> String {
        // En lugar de usar CryptoKit estándar que es fácil de rastrear en IDA, usamos XOR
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
