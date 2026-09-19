import Foundation
import Darwin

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
