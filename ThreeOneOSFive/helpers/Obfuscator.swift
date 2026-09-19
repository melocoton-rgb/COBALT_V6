import Foundation

/// Obfuscator helps protect sensitive strings from being easily extracted by Reverse Engineering tools (Ghidra, Hopper)
public class Obfuscator {
    
    public init() {}
    
    public func reveal(key: [UInt8], salt: String) -> String {
        let saltBytes = [UInt8](salt.utf8)
        let decrypted = key.enumerated().map { (index, element) in
            element ^ saltBytes[index % saltBytes.count]
        }
        return String(bytes: decrypted, encoding: .utf8) ?? ""
    }
    
    public func obfuscate(_ string: String, salt: String) -> [UInt8] {
        let textBytes = [UInt8](string.utf8)
        let saltBytes = [UInt8](salt.utf8)
        let encrypted = textBytes.enumerated().map { (index, element) in
            element ^ saltBytes[index % saltBytes.count]
        }
        return encrypted
    }
}
