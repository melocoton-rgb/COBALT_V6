import Foundation

class CloudPatchManager: ObservableObject {
    static let shared = CloudPatchManager()
    
    @Published var isDownloading = false
    @Published var downloadProgress: Double = 0.0
    
    // Dynamic catalog loaded from the cloud
    @Published var dynamicPatches: [MoonPlacePatchConfig] = MoonPlaceCatalog.patches
    
    func syncCloudPatches(catalogUrl: String, patchKey: String, store: PatchProjectStore) async throws {
        DispatchQueue.main.async { self.isDownloading = true; self.downloadProgress = 0.1 }
        defer { DispatchQueue.main.async { self.isDownloading = false } }
        
        guard let url = URL(string: catalogUrl) else { throw URLError(.badURL) }
        var request = URLRequest(url: url, cachePolicy: .reloadIgnoringLocalCacheData, timeoutInterval: 15)
        
        let (data, response) = try await URLSession.shared.data(for: request)
        guard let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 else {
            throw URLError(.badServerResponse)
        }
        
        // Parse catalog
        guard let catalogDicts = try JSONSerialization.jsonObject(with: data) as? [[String: Any]] else {
            throw URLError(.cannotParseResponse)
        }
        
        let keyData = patchKey.data(using: .utf8)!
        guard let destRoot = try? PatchProjectLibrary.packageRootURL() else { return }
        let fileManager = FileManager.default
        
        var downloadedCount = 0
        let totalCount = catalogDicts.count
        
        var parsedConfigs: [MoonPlacePatchConfig] = []
        
        for dict in catalogDicts {
            guard let downloadUrlString = dict["downloadUrl"] as? String,
                  let downloadUrl = URL(string: downloadUrlString),
                  let originalName = dict["archivo"] as? String,
                  let id = dict["id"] as? String,
                  let nombre = dict["nombre"] as? String,
                  let catString = dict["categoria"] as? String,
                  let icon = dict["icon"] as? String,
                  let modeString = dict["mode"] as? String else { continue }
            
            let mode = MoonPlaceMode(rawValue: modeString) ?? .v1f
            let categoria = MoonPlaceCategory(rawValue: catString) ?? .aimbot
            
            let config = MoonPlacePatchConfig(id: id, nombre: nombre, categoria: categoria, archivo: originalName, icon: icon, mode: mode)
            parsedConfigs.append(config)
            
            let destURL = destRoot.appendingPathComponent(originalName)
            
            // Si ya existe, nos lo saltamos
            if !fileManager.fileExists(atPath: destURL.path) {
                print("Downloading cloud patch: \(originalName)")
                do {
                    let (encData, _) = try await URLSession.shared.data(from: downloadUrl)
                    var decryptedData = encData
                    decryptedData.withUnsafeMutableBytes { (bytes: UnsafeMutableRawBufferPointer) in
                        guard let ptr = bytes.bindMemory(to: UInt8.self).baseAddress else { return }
                        keyData.withUnsafeBytes { keyBytes in
                            guard let keyPtr = keyBytes.bindMemory(to: UInt8.self).baseAddress else { return }
                            let keyLen = keyData.count
                            for i in 0..<encData.count {
                                ptr[i] ^= keyPtr[i % keyLen]
                            }
                        }
                    }
                    try decryptedData.write(to: destURL)
                    print("Successfully saved \(originalName) from cloud")
                } catch {
                    print("Failed to download \(originalName): \(error)")
                }
            }
            
            downloadedCount += 1
            DispatchQueue.main.async {
                self.downloadProgress = Double(downloadedCount) / Double(totalCount)
            }
        }
        
        DispatchQueue.main.async {
            self.dynamicPatches = parsedConfigs.isEmpty ? MoonPlaceCatalog.patches : parsedConfigs
        }
        
        // Refrescar el PatchProjectStore para que detecte los nuevos archivos
        let loadedItems = PatchProjectLibrary.load()
        await store.finishInitialLoad(loadedItems)
    }
}
