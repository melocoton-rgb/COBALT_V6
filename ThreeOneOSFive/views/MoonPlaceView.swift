import SwiftUI

private enum MoonPlaceMode: String, CaseIterable, Identifiable {
    case v1f = "FREE FIRE TH"
    case v2fx = "FREE FIRE MAX"

    var id: String { rawValue }
    
    var imageName: String {
        self == .v1f ? "FFNormal" : "FFMax"
    }
}

private enum MoonPlaceCategory: String, CaseIterable, Identifiable {
    case aimbot = "AIMBOT"
    case hologramas = "HOLO ARMAS"
    case esp = "ESP"
    case hologramaPersonaje = "HOLO PJ"
    var id: String { rawValue }
}

private struct MoonPlacePatchConfig: Identifiable {
    let id: String
    let nombre: String
    let categoria: MoonPlaceCategory
    let archivo: String
    let icon: String
    let mode: MoonPlaceMode

    func matches(_ item: PatchLibraryItem) -> Bool {
        let itemFilename = item.packageURL.lastPathComponent
        if itemFilename.caseInsensitiveCompare(archivo) == .orderedSame {
            return true
        }
        // Normalización tolerante a acentos (NFC/NFD), espacios y guiones
        let simplify = { (s: String) -> String in
            s.folding(options: [.caseInsensitive, .diacriticInsensitive], locale: .current)
                .components(separatedBy: CharacterSet.alphanumerics.inverted)
                .joined()
        }
        return simplify(itemFilename) == simplify(archivo)
    }
}

private enum MoonPlaceCatalog {
    static let patches: [MoonPlacePatchConfig] = [
        // ==================== FREE FIRE TH ====================
        // AIMBOT
        .init(id: "v1f-aimbot-cabeza", nombre: "AIMBOT CABEZA (ANTENA)", categoria: .aimbot, archivo: "AIMBOT CABEZA - ANTENA FFTH.3105", icon: "scope", mode: .v1f),
        .init(id: "v1f-aimbot-cabeza-sa", nombre: "AIMBOT CABEZA (SIN ANTENA)", categoria: .aimbot, archivo: "AIMBOT CABEZA SIN ANTENA FFTH.3105", icon: "scope", mode: .v1f),
        
        .init(id: "v1f-aimbot-cuello", nombre: "AIMBOT CUELLO (ANTENA)", categoria: .aimbot, archivo: "AIMBOT CUELLO - ANTENA FFTH.3105", icon: "scope", mode: .v1f),
        .init(id: "v1f-aimbot-cuello-sa", nombre: "AIMBOT CUELLO (SIN ANTENA)", categoria: .aimbot, archivo: "AIMBOT CUELLO SN ANTENA FFTH.3105", icon: "scope", mode: .v1f),
        
        .init(id: "v1f-aimbot-drag", nombre: "AIMBOT DRAG (ANTENA)", categoria: .aimbot, archivo: "AIMBOT DRAG - ANTENA FFTH.3105", icon: "scope", mode: .v1f),
        .init(id: "v1f-aimbot-drag-sa", nombre: "AIMBOT DRAG (SIN ANTENA)", categoria: .aimbot, archivo: "AIMBOT DRAG SIN ANTENA FFTH.3105", icon: "scope", mode: .v1f),
        
        .init(id: "v1f-aimbot-pecho", nombre: "AIMBOT PECHO (ANTENA)", categoria: .aimbot, archivo: "AIMBOT PECHO - ANTENA FFTH.3105", icon: "scope", mode: .v1f),
        .init(id: "v1f-aimbot-pecho-sa", nombre: "AIMBOT PECHO (SIN ANTENA)", categoria: .aimbot, archivo: "AIMBOT PECHO SN ANTENA  FFTH.3105", icon: "scope", mode: .v1f),
        
        // HOLO ARMAS
        .init(id: "v1f-holo-bordes-azul-blanco", nombre: "HOLO BORDES (AZUL Y BLANCO)", categoria: .hologramas, archivo: "HOLO BORDES - AZUL y BLANCO - FFTH.3105", icon: "scope", mode: .v1f),
        .init(id: "v1f-holo-bordes-rojo-amarillo", nombre: "HOLO BORDES (ROJO Y AMARILLO)", categoria: .hologramas, archivo: "HOLO BORDES - ROJO y AMARILLO - FFTH.3105", icon: "scope", mode: .v1f),
        .init(id: "v1f-holo-bordes-rosa-cian", nombre: "HOLO BORDES (ROSA Y CIÁN)", categoria: .hologramas, archivo: "HOLO BORDES - ROSA y CÍAN - FFTH.3105", icon: "scope", mode: .v1f),
        
        // HOLO PJ
        .init(id: "v1f-holo-pj-azul-blanco", nombre: "HOLO PERSONAJE (AZUL Y BLANCO)", categoria: .hologramaPersonaje, archivo: "HOLO PERSONAJES - AZUL y BLANCO - FFTH.3105", icon: "scope", mode: .v1f),
        .init(id: "v1f-holo-pj-blanco-negro", nombre: "HOLO PERSONAJE (BLANCO Y NEGRO)", categoria: .hologramaPersonaje, archivo: "HOLO PERSONAJES - BLANCO y NEGRO - FFTH.3105", icon: "scope", mode: .v1f),
        .init(id: "v1f-holo-pj-rosa-blanco", nombre: "HOLO PERSONAJE (ROSA Y BLANCO)", categoria: .hologramaPersonaje, archivo: "HOLO PERSONAJES - ROSA  Y BLANCO - FFTH.3105", icon: "scope", mode: .v1f),

        // ==================== FREE FIRE MAX ====================
        // AIMBOT
        .init(id: "v2fx-aimbot-cabeza", nombre: "AIMBOT CABEZA (ANTENA)", categoria: .aimbot, archivo: "AIMBOT CABEZA - ANTENA FFMAX.3105", icon: "scope", mode: .v2fx),
        .init(id: "v2fx-aimbot-cabeza-sa", nombre: "AIMBOT CABEZA (SIN ANTENA)", categoria: .aimbot, archivo: "AIMBOT CABEZA SIN ANTENA FFMAX.3105", icon: "scope", mode: .v2fx),
        
        .init(id: "v2fx-aimbot-cuello", nombre: "AIMBOT CUELLO (ANTENA)", categoria: .aimbot, archivo: "AIMBOT CUELLO - ANTENA FFMAX.3105", icon: "scope", mode: .v2fx),
        .init(id: "v2fx-aimbot-cuello-sa", nombre: "AIMBOT CUELLO (SIN ANTENA)", categoria: .aimbot, archivo: "AIMBOT CUELLO SN ANTENA FFMAX.3105", icon: "scope", mode: .v2fx),
        
        .init(id: "v2fx-aimbot-drag", nombre: "AIMBOT DRAG (ANTENA)", categoria: .aimbot, archivo: "AIMBOT DRAG - ANTENA FFMAX.3105", icon: "scope", mode: .v2fx),
        .init(id: "v2fx-aimbot-drag-sa", nombre: "AIMBOT DRAG (SIN ANTENA)", categoria: .aimbot, archivo: "AIMBOT DRAG SIN ANTENA FFMAX.3105", icon: "scope", mode: .v2fx),
        
        .init(id: "v2fx-aimbot-pecho", nombre: "AIMBOT PECHO (ANTENA)", categoria: .aimbot, archivo: "AIMBOT PECHO - ANTENA FFMAX.3105", icon: "scope", mode: .v2fx),
        
        // HOLO ARMAS
        .init(id: "v2fx-holo-bordes-menta-blanco", nombre: "HOLO BORDES (MENTA Y BLANCO)", categoria: .hologramas, archivo: "HOLO BORDES - MENTA Y BLANCO - FFMAX.3105", icon: "scope", mode: .v2fx),
        .init(id: "v2fx-holo-bordes-orquidea-turquesa", nombre: "HOLO BORDES (ORQUÍDEA Y TURQUESA)", categoria: .hologramas, archivo: "HOLO BORDES - ORQUÍDEA y TURQUESA- FFMAX.3105", icon: "scope", mode: .v2fx),
        .init(id: "v2fx-holo-bordes-rojo-amarillo", nombre: "HOLO BORDES (ROJO Y AMARILLO)", categoria: .hologramas, archivo: "HOLO BORDES - ROJO y AMARILLO - FFMAX.3105", icon: "scope", mode: .v2fx),
        .init(id: "v2fx-holo-bordes-verde-blanco", nombre: "HOLO BORDES (VERDE Y BLANCO)", categoria: .hologramas, archivo: "HOLO BORDES - VERDE y BLANCO - FFMAX.3105", icon: "scope", mode: .v2fx),
        
        // HOLO PJ
        .init(id: "v2fx-holo-pj-azul-celeste", nombre: "HOLO PERSONAJE (AZUL Y CELESTE)", categoria: .hologramaPersonaje, archivo: "HOLO PERSONAJES - AZUL y CELESTE - FFMAX.3105", icon: "scope", mode: .v2fx),
        .init(id: "v2fx-holo-pj-rosa-blanco", nombre: "HOLO PERSONAJE (ROSA Y BLANCO)", categoria: .hologramaPersonaje, archivo: "HOLO PERSONAJES - ROSA y BLANCO - FFMAX.3105", icon: "scope", mode: .v2fx),
        .init(id: "v2fx-holo-pj-verde-cian", nombre: "HOLO PERSONAJE (VERDE Y CIÁN)", categoria: .hologramaPersonaje, archivo: "HOLO PERSONAJES - VERDE y CÍAN - FFMAX.3105", icon: "scope", mode: .v2fx)
    ]
}

@MainActor
private final class MoonPlaceAuthStore: ObservableObject {
    @Published var isAuthenticated = false
    @Published var isRestoring = false
    @Published var username = ""
    @Published var phone = ""
    @Published var expiresAt: Date?
    @Published var errorMessage: String?
    @Published var isWorking = false
    @Published var announcementMessage: String?
    @Published var announcementLevel: String = "info"
    @Published var announcementEnabled: Bool = false
    @Published var supportUrl: String?
    /// Opciones o funciones desactivadas remotamente por el administrador
    @Published var disabledFeatures: Set<String> = []
    @Published var disabledFeatureMessage: String = "Esta función está desactivada por el momento."
    /// URL de descarga cuando la clave requiere actualizar la app.
    @Published var loginUpdateUrl: String?

    func isFeatureDisabled(option: MoonPlacePatchConfig) -> Bool {
        guard !disabledFeatures.isEmpty else { return false }
        let id = option.id.lowercased()
        let nombre = option.nombre.lowercased()
        let archivo = option.archivo.lowercased()
        let cat = option.categoria.rawValue.lowercased()
        
        return disabledFeatures.contains(id) ||
               disabledFeatures.contains(nombre) ||
               disabledFeatures.contains(archivo) ||
               disabledFeatures.contains(cat)
    }
    /// UID del documento en Firestore (= el ID real del doc de licencia).
    /// Se obtiene del JWT del custom token y se usa en checkAccess() para
    /// construir el path correcto a /keys/{uid}.
    private var firestoreDocUID: String = ""

    var formattedExpiresAt: String {
        guard let expiresAt = expiresAt else { return "Permanente" }
        let fmt = DateFormatter()
        fmt.locale = Locale(identifier: "es_ES")
        fmt.dateFormat = "d MMM yyyy"
        return fmt.string(from: expiresAt)
    }

    var remainingDaysFormatted: String {
        guard let expiresAt = expiresAt else { return "Ilimitados" }
        let days = Calendar.current.dateComponents([.day], from: Date(), to: expiresAt).day ?? 0
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.locale = Locale(identifier: "es_ES")
        return formatter.string(from: NSNumber(value: max(0, days))) ?? "\(max(0, days))"
    }

    private let client: any MoonPlaceSessionBackend

    init() {
        client = FirebaseAuthenticationClient.isConfigured ? FirebaseAuthenticationClient() : SupabaseAuthenticationClient()
        guard let cached = client.cachedProfile() else { return }
        username = cached.username
        phone = cached.phone
        expiresAt = cached.expiresAt
        isRestoring = true
        Task { @MainActor [weak self] in
            guard let self = self else { return }
            
            // Si no hay sello de seguridad (ej. reinstaló la app y se borró UserDefaults),
            // invalidamos la sesión restaurada del Keychain y forzamos a loguear de nuevo.
            guard MoonKeyValidator.verifySecuritySeal() else {
                self.client.signOut(username: self.username)
                self.username = ""
                self.phone = ""
                self.expiresAt = nil
                self.isAuthenticated = false
                self.isRestoring = false
                return
            }

            if let restored = await self.client.restoreSession() {
                self.username = restored.username
                self.phone = restored.phone
                self.expiresAt = restored.expiresAt
                
                // Asegurarse de tener el UID cargado para checkAccess()
                if let idToken = FirebaseTokenStore.load(service: "moon.place.firebase.id-token", account: restored.username) {
                    self.firestoreDocUID = Self.extractUID(from: idToken) ?? restored.username
                }

                // Verificar baneos/mantenimiento en tiempo real al abrir la app
                do {
                    try await self.checkAccess()
                    await self.fetchGlobalSettings()
                    self.isAuthenticated = true
                    self.updateOnlineStatus(isOnline: true)
                } catch {
                    self.errorMessage = error.localizedDescription
                    self.client.signOut(username: self.username)
                    self.username = ""
                    self.phone = ""
                    self.expiresAt = nil
                    self.isAuthenticated = false
                }
            } else {
                self.username = ""
                self.phone = ""
                self.expiresAt = nil
            }
            self.isRestoring = false
        }
    }

    func login(key: String) {
        guard !key.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            errorMessage = "Enter your license key."
            return
        }
        isWorking = true
        errorMessage = nil
        Task { @MainActor [weak self] in
            guard let self = self else { return }
            do {
                let result = try await client.login(username: "user", password: "password", key: key)
                // Extraer el UID del ID Token guardado en el Keychain (sub claim del JWT)
                // El UID es el ID del documento en Firestore, no el username de display.
                if let idToken = FirebaseTokenStore.load(service: "moon.place.firebase.id-token", account: result.username) {
                    self.firestoreDocUID = Self.extractUID(from: idToken) ?? result.username
                }
                await self.fetchGlobalSettings()
                apply(result)
                updateOnlineStatus(isOnline: true)
            } catch let keyErr as MoonKeyValidator.KeyError {
                isWorking = false
                errorMessage = keyErr.errorDescription
                if keyErr == .outdated {
                    self.loginUpdateUrl = MoonKeyValidator.lastUpdateUrl
                }
            } catch {
                isWorking = false
                errorMessage = error.localizedDescription
            }
        }
    }

    /// Extrae el `sub` (UID de Firebase) del payload de un JWT.
    private static func extractUID(from jwt: String) -> String? {
        let segments = jwt.split(separator: ".")
        guard segments.count == 3 else { return nil }
        var base64 = String(segments[1])
            .replacingOccurrences(of: "-", with: "+")
            .replacingOccurrences(of: "_", with: "/")
        while base64.count % 4 != 0 { base64.append("=") }
        guard let data = Data(base64Encoded: base64),
              let obj = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
              let uid = obj["user_id"] as? String ?? obj["sub"] as? String
        else { return nil }
        return uid
    }

    private func apply(_ result: MoonPlaceAuthenticationResult) {
        MoonKeyValidator.stampSecuritySeal()
        username = result.username
        phone = result.phone
        expiresAt = result.expiresAt
        isAuthenticated = true
        isWorking = false
        errorMessage = nil
    }

    func logout() {
        MoonKeyValidator.removeSecuritySeal()
        updateOnlineStatus(isOnline: false)
        client.signOut(username: username)
        username = ""
        phone = ""
        expiresAt = nil
        isAuthenticated = false
        isRestoring = false
    }

    /// Verificación en tiempo real contra Firestore usando el ID Token del cliente.
    /// Usa el UID real del documento (no el username de display) para el path.
    func checkAccess() async throws {
        // Usamos el UID del documento; si por alguna razón no está guardado,
        // intentamos extraerlo del token almacenado.
        let uid: String
        if !firestoreDocUID.isEmpty {
            uid = firestoreDocUID
        } else if let idToken = FirebaseTokenStore.load(service: "moon.place.firebase.id-token", account: username),
                  let extracted = Self.extractUID(from: idToken) {
            uid = extracted
            firestoreDocUID = extracted
        } else {
            throw MoonKeyValidator.KeyError.networkError
        }

        guard let idToken = FirebaseTokenStore.load(service: "moon.place.firebase.id-token", account: username) else {
            throw MoonKeyValidator.KeyError.networkError
        }

        // Consultar el documento de la llave usando el UID real del documento
        guard let docURL = URL(string: "https://firestore.googleapis.com/v1/projects/keyoutsystem-358ef/databases/(default)/documents/keys/\(uid)") else {
            throw MoonKeyValidator.KeyError.networkError
        }
        var request = URLRequest(url: docURL, cachePolicy: .reloadIgnoringLocalCacheData, timeoutInterval: 10)
        request.httpMethod = "GET"
        request.setValue("Bearer \(idToken)", forHTTPHeaderField: "Authorization")

        let (data, response) = try await URLSession.shared.data(for: request)

        guard let httpResponse = response as? HTTPURLResponse else {
            throw MoonKeyValidator.KeyError.networkError
        }

        switch httpResponse.statusCode {
        case 200: break
        case 403: throw MoonKeyValidator.KeyError.maintenance // Reglas bloquean: mantenimiento o token inválido
        case 401: throw MoonKeyValidator.KeyError.networkError
        case 404: throw MoonKeyValidator.KeyError.banned      // Llave eliminada del sistema
        default:  throw MoonKeyValidator.KeyError.networkError
        }

        guard let json = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
              let fields = json["fields"] as? [String: Any] else {
            throw MoonKeyValidator.KeyError.invalidResponse
        }

        // Verificar estado baneado
        if let statusField = fields["status"] as? [String: Any],
           let status = statusField["stringValue"] as? String,
           status.lowercased() == "banned" {
            throw MoonKeyValidator.KeyError.banned
        }

        if let isMaintenance = fields["isMaintenance"] as? [String: Any],
           let boolValue = isMaintenance["booleanValue"] as? Bool, boolValue == true {
            throw MoonKeyValidator.KeyError.maintenance
        }

        // Verificar expiración en tiempo real
        if let expField = fields["expires_at"] as? [String: Any],
           let expStr = expField["timestampValue"] as? String {
            var cleanedStr = expStr
            if let dotIndex = cleanedStr.lastIndex(of: "."), let zIndex = cleanedStr.lastIndex(of: "Z") {
                cleanedStr = String(cleanedStr[..<dotIndex]) + "Z"
            }
            let formatter = ISO8601DateFormatter()
            formatter.formatOptions = [.withInternetDateTime]
            let expDate = formatter.date(from: cleanedStr) ?? ISO8601DateFormatter().date(from: expStr)
            
            if let date = expDate {
                Task { @MainActor in
                    self.expiresAt = date
                }
                if date < Date() {
                    throw MoonKeyValidator.KeyError.expired
                }
            } else {
                throw MoonKeyValidator.KeyError.expired
            }
        }
    }
    
    /// Actualiza el estado online/offline en Firestore
    func updateOnlineStatus(isOnline: Bool) {
        guard isAuthenticated else { return }
        let uid = firestoreDocUID
        guard !uid.isEmpty else { return }
        
        guard let idToken = FirebaseTokenStore.load(service: "moon.place.firebase.id-token", account: username) else {
            return
        }
        
        guard let docURL = URL(string: "https://firestore.googleapis.com/v1/projects/keyoutsystem-358ef/databases/(default)/documents/keys/\(uid)?updateMask.fieldPaths=isOnline&updateMask.fieldPaths=lastSeen") else {
            return
        }
        
        var request = URLRequest(url: docURL)
        request.httpMethod = "PATCH"
        request.setValue("Bearer \(idToken)", forHTTPHeaderField: "Authorization")
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        
        let nowStr = ISO8601DateFormatter().string(from: Date())
        let body: [String: Any] = [
            "fields": [
                "isOnline": ["booleanValue": isOnline],
                "lastSeen": ["timestampValue": nowStr]
            ]
        ]
        request.httpBody = try? JSONSerialization.data(withJSONObject: body)
        
        Task {
            do {
                _ = try await URLSession.shared.data(for: request)
            } catch {
                print("Failed to update online status:", error)
            }
        }
    }

    func fetchGlobalSettings() async {
        guard let docURL = URL(string: "https://firestore.googleapis.com/v1/projects/keyoutsystem-358ef/databases/(default)/documents/settings/global") else { return }
        
        var request = URLRequest(url: docURL, cachePolicy: .reloadIgnoringLocalCacheData, timeoutInterval: 10)
        request.httpMethod = "GET"
        if let idToken = FirebaseTokenStore.load(service: "moon.place.firebase.id-token", account: username) {
            request.setValue("Bearer \(idToken)", forHTTPHeaderField: "Authorization")
        }
        
        do {
            let (data, response) = try await URLSession.shared.data(for: request)
            guard let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 else { return }
            
            if let json = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
               let fields = json["fields"] as? [String: Any] {
                
                await MainActor.run {
                    if let msg = fields["announcementMessage"] as? [String: Any], let str = msg["stringValue"] as? String {
                        self.announcementMessage = str
                    }
                    if let lvl = fields["announcementLevel"] as? [String: Any], let str = lvl["stringValue"] as? String {
                        self.announcementLevel = str
                    }
                    if let enabled = fields["announcementEnabled"] as? [String: Any], let boolVal = enabled["booleanValue"] as? Bool {
                        self.announcementEnabled = boolVal
                    }
                    if let support = fields["supportUrl"] as? [String: Any], let str = support["stringValue"] as? String {
                        self.supportUrl = str
                    }
                    if let patchPw = fields["patchPassword"] as? [String: Any], let str = patchPw["stringValue"] as? String {
                        UserDefaults.standard.set(str, forKey: "cobalt_patch_password")
                    }

                    // Feature Flags Remotos (Opciones deshabilitadas por el admin)
                    if let disabledMsgObj = fields["disabledFeatureMessage"] as? [String: Any],
                       let customMsg = disabledMsgObj["stringValue"] as? String, !customMsg.isEmpty {
                        self.disabledFeatureMessage = customMsg
                    }

                    var parsedDisabled = Set<String>()

                    // 1. Array de strings (IDs de opciones o nombres)
                    if let arrayObj = fields["disabledFeatures"] as? [String: Any],
                       let arrayVal = arrayObj["arrayValue"] as? [String: Any],
                       let values = arrayVal["values"] as? [[String: Any]] {
                        for v in values {
                            if let s = v["stringValue"] as? String {
                                parsedDisabled.insert(s.trimmingCharacters(in: .whitespacesAndNewlines).lowercased())
                            }
                        }
                    }

                    // 2. Map de clave -> booleano (true = desactivado)
                    if let mapObj = fields["disabledFeatures"] as? [String: Any],
                       let mapVal = mapObj["mapValue"] as? [String: Any],
                       let mapFields = mapVal["fields"] as? [String: Any] {
                        for (k, v) in mapFields {
                            if let boolDict = v as? [String: Any], let isOff = boolDict["booleanValue"] as? Bool, isOff == true {
                                parsedDisabled.insert(k.trimmingCharacters(in: .whitespacesAndNewlines).lowercased())
                            }
                        }
                    }

                    // 3. String con valores separados por coma
                    if let strObj = fields["disabledFeatures"] as? [String: Any],
                       let strVal = strObj["stringValue"] as? String {
                        for part in strVal.components(separatedBy: ",") {
                            let trimmed = part.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
                            if !trimmed.isEmpty {
                                parsedDisabled.insert(trimmed)
                            }
                        }
                    }

                    self.disabledFeatures = parsedDisabled
                }
            }
        } catch {
            print("Failed to fetch global settings:", error)
        }
    }
}

public struct MoonPlaceView: View {
    @EnvironmentObject private var patchStore: PatchProjectStore
    @Environment(\.scenePhase) private var scenePhase
    @StateObject private var auth = MoonPlaceAuthStore()
    @State private var selectedMode: MoonPlaceMode?
    
    @State private var selectedOption: MoonPlacePatchConfig?
    @State private var workingOptionID: String?
    @State private var message: String?
    @State private var updateUrl: String?
    @State private var showColorPicker = false
    @State private var showAnnouncement = false
    @AppStorage("lastSeenAnnouncement") private var lastSeenAnnouncement = ""
    @ObservedObject private var accentStore = AccentColorStore.shared

    // Heartbeat timer (120 segundos para revisión constante)
    let heartbeatTimer = Timer.publish(every: 120, on: .main, in: .common).autoconnect()

    public init() {}

    public var body: some View {
        ZStack {
            MoonPlaceBackground()
            .onReceive(NotificationCenter.default.publisher(for: NSNotification.Name("ForceLogout"))) { _ in
                auth.logout()
            }
            if !auth.isAuthenticated {
                MoonPlaceLoginView(auth: auth)
                    .transition(.opacity.combined(with: .move(edge: .bottom)))
            } else if selectedMode == nil {
                MoonPlaceModeView(auth: auth, selectedMode: $selectedMode, onColorPicker: { showColorPicker = true })
                    .transition(.opacity)
            } else {
                MoonPlaceSelectorView(
                    auth: auth,
                    mode: selectedMode!,
                    items: patchStore.items,
                    isBusy: patchStore.isBusy,
                    workingOptionID: workingOptionID,
                    onBack: { selectedMode = nil },
                    onToggle: toggle,
                    onColorPicker: { showColorPicker = true }
                )
                .transition(.opacity.combined(with: .move(edge: .trailing)))
            }
        }
        .overlay {
            if showAnnouncement, let msg = auth.announcementMessage, auth.announcementEnabled {
                MoonPlaceAnnouncementModal(
                    message: msg,
                    level: auth.announcementLevel,
                    onDismiss: {
                        let impact = UIImpactFeedbackGenerator(style: .medium)
                        impact.impactOccurred()
                        lastSeenAnnouncement = msg
                        withAnimation { showAnnouncement = false }
                    }
                )
            }
        }
        .animation(.easeInOut(duration: 0.35), value: auth.isAuthenticated)
        .animation(.easeInOut(duration: 0.35), value: selectedMode)
        .sheet(item: $selectedOption) { option in
            MoonPlacePatchInfoView(option: option, item: matchingItem(for: option))
        }
        .sheet(isPresented: $showColorPicker) {
            CobaltColorPickerView()
        }
        .alert("COBALT", isPresented: Binding(get: { message != nil }, set: { if !$0 { message = nil; updateUrl = nil } })) {
            if let updateUrl = updateUrl, let url = URL(string: updateUrl) {
                Button("Actualizar") {
                    UIApplication.shared.open(url)
                    message = nil
                    self.updateUrl = nil
                }
            } else {
                Button("OK", role: .cancel) { message = nil; updateUrl = nil }
            }
        } message: {
            Text(message ?? "")
        }
        .onChange(of: auth.errorMessage) { msg in
            if let msg = msg {
                if let urlString = auth.loginUpdateUrl {
                    updateUrl = urlString
                    message = "Versión desactualizada. Por favor, actualiza la aplicación a la nueva versión requerida."
                    auth.loginUpdateUrl = nil
                } else {
                    message = msg
                }
                auth.errorMessage = nil
            }
        }
        .onChange(of: scenePhase) { newPhase in
            if auth.isAuthenticated {
                if newPhase == .active {
                    auth.updateOnlineStatus(isOnline: true)
                    Task { await auth.fetchGlobalSettings() }
                } else if newPhase == .background {
                    // Poner offline correctamente al minimizar
                    auth.updateOnlineStatus(isOnline: false)
                }
            }
        }
        .onReceive(NotificationCenter.default.publisher(for: UIApplication.willTerminateNotification)) { _ in
            if auth.isAuthenticated {
                auth.updateOnlineStatus(isOnline: false)
                // Pequeña pausa para permitir que la petición de red se envíe antes de que iOS mate el proceso
                Thread.sleep(forTimeInterval: 0.5)
            }
        }
        .onReceive(heartbeatTimer) { _ in
            if auth.isAuthenticated && scenePhase == .active {
                auth.updateOnlineStatus(isOnline: true)
                Task { 
                    await auth.fetchGlobalSettings()
                    do {
                        try await auth.checkAccess()
                    } catch {
                        if let keyErr = error as? MoonKeyValidator.KeyError,
                           (keyErr == .banned || keyErr == .maintenance || keyErr == .expired) {
                            await MainActor.run {
                                DispatchQueue.global(qos: .userInitiated).async {
                                    DevicePatchService.restoreAllActive()
                                }
                                auth.logout()
                                message = keyErr.errorDescription
                            }
                        }
                    }
                }
            }
        }
        .onAppear {
            checkAnnouncement(msg: auth.announcementMessage, enabled: auth.announcementEnabled)
        }
        .onChange(of: auth.announcementMessage) { msg in
            checkAnnouncement(msg: msg, enabled: auth.announcementEnabled)
        }
        .onChange(of: auth.announcementEnabled) { enabled in
            checkAnnouncement(msg: auth.announcementMessage, enabled: enabled)
        }
        .onDisappear {
            // Se mantiene online al desaparecer vistas internas
        }
    }

    private func checkAnnouncement(msg: String?, enabled: Bool) {
        if let msg = msg, enabled, lastSeenAnnouncement != msg, auth.isAuthenticated {
            withAnimation { showAnnouncement = true }
        } else if !enabled || (msg != nil && lastSeenAnnouncement == msg) {
            withAnimation { showAnnouncement = false }
        }
    }

    private func matchingItem(for option: MoonPlacePatchConfig) -> PatchLibraryItem? {
        AntiGhidra.shared.obfuscateControlFlow()
        return patchStore.items.first(where: option.matches)
    }

    private func toggle(_ option: MoonPlacePatchConfig) {
        AntiGhidra.shared.obfuscateControlFlow()
        
        // Bloqueo de seguridad remoto si la función fue desactivada desde el admin
        if auth.isFeatureDisabled(option: option) {
            Task { @MainActor in
                self.message = auth.disabledFeatureMessage
            }
            return
        }
        
        // TRAMPA 1: Sello criptográfico
        guard MoonKeyValidator.verifySecuritySeal() else {
            Task { @MainActor in
                self.message = "Error: Invalid security seal"
                self.auth.logout()
            }
            return
        }
        
        // TRAMPA 2: Nombre de la app original
        let displayName = (Bundle.main.infoDictionary?["CFBundleDisplayName"] as? String) ?? (Bundle.main.infoDictionary?["CFBundleName"] as? String) ?? ""
        let validNames = ["COBALT", "COBALT V6", "COBALT V6.0", "COBALT V5.2", "COBALT V4.1"]
        guard validNames.contains(displayName) else {
            Task { @MainActor in
                self.message = "Error: App has been modified"
                self.auth.logout()
            }
            return
        }
        
        guard let item = matchingItem(for: option), let project = item.project else {
            message = "Import the matching .3105 package in Advanced Patches before using this option."
            return
        }
        guard workingOptionID == nil else { return }
        workingOptionID = option.id
        
        Task.detached(priority: .userInitiated) {
            do {
                // TRAMPA 3: Verificación en tiempo real contra el servidor
                try await auth.checkAccess()
                        
                        let itemID = item.id
                        let schemaVersion = item.summary.schemaVersion
                        let canInspect = item.canInspectContents
                        
                        let autoDisable = UserDefaults.standard.bool(forKey: "autoDisableAims")
                        let isAimbot = option.categoria == .aimbot

                        try await Task.detached {
                            if let receipt = DevicePatchService.latestReceipt(projectID: itemID) {
                                try DevicePatchService.restore(receipt: receipt)
                            } else {
                                let source = schemaVersion >= 2 && canInspect
                                    ? try PatchProjectLibrary.synchronizeWorkspace(item: item)
                                    : project
                                    
                                _ = try DevicePatchService.apply(project: source)
                                
                                // LOGICA DE AUTO-DESACTIVACION CORRECTA (Server-Side approach)
                                if isAimbot && autoDisable {
                                    DispatchQueue.global().asyncAfter(deadline: .now() + 12.0) {
                                        // Verificar si TODAVIA sigue activo después de 12 segundos reales
                                        if let activeReceipt = DevicePatchService.latestReceipt(projectID: itemID) {
                                            try? DevicePatchService.restore(receipt: activeReceipt)
                                            // Forzar refresco visual
                                            DispatchQueue.main.async {
                                                NotificationCenter.default.post(name: NSNotification.Name("ForceRefreshToggles"), object: nil)
                                            }
                                        }
                                    }
                                }
                            }
                        }.value
                        
                        await MainActor.run {
                            patchStore.reload()
                            workingOptionID = nil
                        }
            } catch let error as MoonKeyValidator.KeyError {
                await MainActor.run {
                    workingOptionID = nil
                    message = error.errorDescription
                    if error == .outdated { self.updateUrl = MoonKeyValidator.lastUpdateUrl }
                    if error == .banned || error == .expired || error == .maintenance || error == .outdated {
                        auth.logout() // Revocar acceso inmediatamente
                    }
                }
            } catch let error as PatchPackageError {
                await MainActor.run {
                    workingOptionID = nil
                    message = error.localizedDescription
                }
            } catch {
                await MainActor.run {
                    workingOptionID = nil
                    message = "The patch operation failed. Check device support and the target app."
                }
            }
        }
    }
}

private struct MoonPlaceBackground: View {
    var body: some View {
        CobaltDynamicWavesBackground()
    }
}

private struct MoonPlaceLoginView: View {
    @ObservedObject var auth: MoonPlaceAuthStore
    @ObservedObject private var theme = AccentColorStore.shared

    @State private var key = ""
    private var savedLicenseKey: String {
        get { FirebaseTokenStore.load(service: "moon.place.licenseKey", account: "default") ?? "" }
        nonmutating set { 
            if newValue.isEmpty {
                FirebaseTokenStore.delete(service: "moon.place.licenseKey", account: "default")
            } else {
                FirebaseTokenStore.save(newValue, service: "moon.place.licenseKey", account: "default")
            }
        }
    }
    @State private var rememberKey = true

    var body: some View {
        VStack(spacing: 22) {
            Image("CobaltLogo")
                .resizable()
                .scaledToFit()
                .frame(width: 104, height: 104)
                .clipShape(Circle())
                .overlay(Circle().stroke(theme.borderGradient, lineWidth: 1.8))
                .moonGlow(theme.accentColor, radius: 8)

            Text("WELCOME TO COBALT")
                .font(CobaltTypography.heroTitle)
                .foregroundStyle(theme.textGradient)
                .tracking(1.5)

            Text("Secure access to your control system")
                .font(CobaltTypography.subtitle)
                .foregroundStyle(Color(white: 0.70))
                .tracking(0.3)
                .multilineTextAlignment(.center)

            VStack(spacing: 12) {
                MoonPlaceField(title: "LICENSE KEY", text: $key, icon: "key.fill")
            }

            if auth.isRestoring {
                HStack(spacing: 8) {
                    ProgressView().tint(theme.accentColor)
                    Text("RESTORING SESSION...")
                        .font(CobaltTypography.badgeText)
                        .foregroundStyle(theme.accentColor)
                }
            }

            Button {
                if rememberKey { savedLicenseKey = key } else { savedLicenseKey = "" }
                auth.login(key: key)
            } label: {
                if auth.isWorking {
                    ProgressView().tint(.black)
                } else {
                    Text("LOGIN")
                        .font(CobaltTypography.cardTitle.weight(.heavy))
                        .tracking(1)
                }
            }
            .buttonStyle(MoonPlacePrimaryButton())
            .disabled(auth.isWorking || auth.isRestoring)

            Toggle("Remember License Key", isOn: $rememberKey)
                .font(CobaltTypography.cardSubtitle.weight(.semibold))
                .foregroundStyle(.white.opacity(0.8))
                .toggleStyle(SwitchToggleStyle(tint: theme.accentColor))
                .padding(.top, 8)
                .padding(.horizontal, 4)
            
            if let error = auth.errorMessage {
                Text(error)
                    .font(CobaltTypography.cardSubtitle.weight(.semibold))
                    .foregroundStyle(Color(hex: "#FF5252"))
                    .multilineTextAlignment(.center)
            }
        }
        .cobaltCard(cornerRadius: 22, innerPadding: 24)
        .padding(28)
        .frame(maxWidth: 440)
        .onAppear {
            if !savedLicenseKey.isEmpty {
                key = savedLicenseKey
                rememberKey = true
            }
        }
    }
}

private struct MoonPlaceModeView: View {
    @ObservedObject var auth: MoonPlaceAuthStore
    @Binding var selectedMode: MoonPlaceMode?
    var onColorPicker: () -> Void = {}
    @ObservedObject private var theme = AccentColorStore.shared

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 20) {
                // Top Action Bar
                HStack {
                    Spacer()
                    Button(action: onColorPicker) {
                        Circle()
                            .fill(Color(hex: "#101116").opacity(0.85))
                            .frame(width: 40, height: 40)
                            .overlay(Circle().stroke(theme.borderGradient, lineWidth: 1.0))
                            .overlay(
                                Image(systemName: "gearshape.fill")
                                    .font(.system(size: 16, weight: .semibold))
                                    .foregroundStyle(theme.accentColor)
                            )
                    }
                    .buttonStyle(.plain)
                }
                .padding(.horizontal, 4)
                .padding(.top, 4)

                // Top Logo & Header
                VStack(spacing: 12) {
                    Image("CobaltLogo")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 86, height: 86)
                        .clipShape(Circle())
                        .overlay(Circle().stroke(theme.borderGradient, lineWidth: 1.8))
                        .shadow(color: theme.accentGlow, radius: 8)
                    
                    Text("PERFILES COBALT")
                        .font(CobaltTypography.heroTitle)
                        .foregroundStyle(theme.textGradient)
                        .tracking(2)
                    
                    Text("Selecciona tu versión del juego")
                        .font(CobaltTypography.subtitle)
                        .foregroundStyle(Color(white: 0.70))
                    
                    CobaltDiamondDivider()
                }
                .padding(.bottom, 6)
                
                // Game version selection cards
                VStack(spacing: 14) {
                    ForEach(MoonPlaceMode.allCases) { mode in
                        Button { 
                            let impact = UIImpactFeedbackGenerator(style: .medium)
                            impact.impactOccurred()
                            selectedMode = mode 
                        } label: {
                            HStack(spacing: 16) {
                                Image(mode.imageName)
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 48, height: 48)
                                    .clipShape(Circle())
                                    .overlay(Circle().stroke(theme.borderGradient, lineWidth: 1.2))
                                
                                VStack(alignment: .leading, spacing: 3) {
                                    Text(mode.rawValue)
                                        .font(CobaltTypography.cardTitle)
                                        .foregroundStyle(.white)
                                    
                                    Text("Abrir panel de control")
                                        .font(CobaltTypography.cardSubtitle)
                                        .foregroundStyle(Color(white: 0.65))
                                }
                                Spacer()
                                
                                Circle()
                                    .fill(Color(hex: "#14151B"))
                                    .frame(width: 34, height: 34)
                                    .overlay(Circle().stroke(theme.borderGradient, lineWidth: 1.0))
                                    .overlay(
                                        Image(systemName: "chevron.right")
                                            .font(.system(size: 13, weight: .bold))
                                            .foregroundStyle(theme.accentColor)
                                    )
                            }
                            .cobaltCard(cornerRadius: 18, innerPadding: 16)
                        }
                        .buttonStyle(.plain)
                    }
                }
                
                // License & Expiration details
                MoonPlaceAccountBadge(auth: auth)
                    .padding(.top, 2)
                
                // Footer / Credits card
                VStack(spacing: 4) {
                    Text("ENYELL TOOLS Y ALEX LANDS")
                        .font(CobaltTypography.cardTitle.weight(.heavy))
                        .foregroundStyle(theme.textGradient)
                        .tracking(1)
                    Text("Enyell Dev")
                        .font(CobaltTypography.cardSubtitle.weight(.medium))
                        .foregroundStyle(.white)
                    Text("Systems Developer & Designer")
                        .font(CobaltTypography.footer)
                        .foregroundStyle(Color(white: 0.75))
                    Text("COBALT V6 · Versión 6.0")
                        .font(CobaltTypography.footer.weight(.bold))
                        .foregroundStyle(theme.accentColor)
                        .padding(.top, 2)
                }
                .frame(maxWidth: .infinity)
                .cobaltCard(cornerRadius: 18, innerPadding: 14)
                .padding(.top, 6)
                .padding(.bottom, 24)
            }
            .padding(.horizontal, 24)
            .frame(maxWidth: 480)
        }
    }
}

private struct MoonPlaceSelectorView: View {
    @ObservedObject var auth: MoonPlaceAuthStore
    let mode: MoonPlaceMode
    let items: [PatchLibraryItem]
    let isBusy: Bool
    let workingOptionID: String?
    let onBack: () -> Void
    let onToggle: (MoonPlacePatchConfig) -> Void
    let onColorPicker: () -> Void

    @State private var activeTab: MoonPlaceCategory = .aimbot
    @State private var disabledAlertText: String?
    @ObservedObject private var theme = AccentColorStore.shared

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 16) {
                // Top Header Navigation Bar
                HStack {
                    Button(action: onBack) { 
                        Circle()
                            .fill(Color(hex: "#101116").opacity(0.85))
                            .frame(width: 40, height: 40)
                            .overlay(Circle().stroke(theme.borderGradient, lineWidth: 1.0))
                            .overlay(
                                Image(systemName: "chevron.left")
                                    .font(.system(size: 15, weight: .bold))
                                    .foregroundStyle(theme.accentColor)
                            )
                    }
                    .buttonStyle(.plain)
                    
                    Spacer()
                    
                    Text("COBALT")
                        .font(CobaltTypography.screenTitle)
                        .foregroundStyle(.white)
                        .tracking(3)
                    
                    Spacer()
                    
                    Button(action: onColorPicker) {
                        Circle()
                            .fill(Color(hex: "#101116").opacity(0.85))
                            .frame(width: 40, height: 40)
                            .overlay(Circle().stroke(theme.borderGradient, lineWidth: 1.0))
                            .overlay(
                                Image(systemName: "gearshape.fill")
                                    .font(.system(size: 16, weight: .semibold))
                                    .foregroundStyle(theme.accentColor)
                            )
                    }
                    .buttonStyle(.plain)
                }
                .padding(.horizontal, 4)
                .padding(.top, 4)
                
                // Header Card ("Panel de control", mode name with red accent, status badge)
                VStack(spacing: 8) {
                    Text("Panel de control")
                        .font(CobaltTypography.screenTitle)
                        .foregroundStyle(.white)
                    
                    HStack(spacing: 8) {
                        Rectangle()
                            .fill(LinearGradient(colors: [Color.clear, theme.accentColor.opacity(0.6)], startPoint: .leading, endPoint: .trailing))
                            .frame(width: 28, height: 1)
                        
                        Text("• \(mode.rawValue) •")
                            .font(CobaltTypography.subtitle.weight(.bold))
                            .foregroundStyle(Color(hex: "#FF3B30"))
                            .tracking(0.5)
                        
                        Rectangle()
                            .fill(LinearGradient(colors: [theme.accentColor.opacity(0.6), Color.clear], startPoint: .leading, endPoint: .trailing))
                            .frame(width: 28, height: 1)
                    }
                    
                    HStack(spacing: 6) {
                        Circle()
                            .fill(Color(hex: "#22C55E"))
                            .frame(width: 6, height: 6)
                            .shadow(color: Color(hex: "#22C55E"), radius: 3)
                        Text("Sistema en línea")
                            .font(CobaltTypography.badgeText)
                            .foregroundStyle(Color.white.opacity(0.92))
                    }
                    .padding(.horizontal, 12)
                    .padding(.vertical, 5)
                    .background(Color(hex: "#0E1810").opacity(0.7), in: Capsule())
                    .overlay(Capsule().stroke(Color(hex: "#22C55E").opacity(0.4), lineWidth: 1))
                }
                .frame(maxWidth: .infinity)
                .cobaltCard(cornerRadius: 20, innerPadding: 16)
                
                // Category Tabs Selector
                HStack(spacing: 4) {
                    ForEach([MoonPlaceCategory.aimbot, .hologramas, .esp, .hologramaPersonaje]) { tab in
                        Button {
                            let impact = UIImpactFeedbackGenerator(style: .light)
                            impact.impactOccurred()
                            withAnimation(.easeInOut(duration: 0.18)) {
                                activeTab = tab
                            }
                        } label: {
                            Text(tab.rawValue)
                                .font(CobaltTypography.tabTitle)
                                .foregroundStyle(activeTab == tab ? Color.black : Color.white.opacity(0.85))
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 10)
                                .background(
                                    activeTab == tab
                                        ? AnyView(RoundedRectangle(cornerRadius: 12).fill(theme.activeTabGradient).shadow(color: theme.accentGlow, radius: 4, x: 0, y: 1))
                                        : AnyView(Color.clear)
                                )
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(4)
                .background(Color(hex: "#0F1116").opacity(0.85), in: RoundedRectangle(cornerRadius: 16))
                .overlay(RoundedRectangle(cornerRadius: 16).stroke(theme.borderGradient, lineWidth: 1.0))
                .padding(.vertical, 4)

                // List of options for the active tab
                VStack(spacing: 10) {
                    let visibleOptions = MoonPlaceCatalog.patches.filter { $0.mode == mode && $0.categoria == activeTab }
                    if visibleOptions.isEmpty {
                        VStack(spacing: 8) {
                            Image(systemName: "tray.fill")
                                .font(.title2)
                                .foregroundStyle(theme.accentColor.opacity(0.6))
                            Text("No hay opciones disponibles")
                                .font(CobaltTypography.cardSubtitle)
                                .foregroundStyle(Color.white.opacity(0.5))
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 36)
                        .cobaltCard(cornerRadius: 16, innerPadding: 16)
                    } else {
                        ForEach(visibleOptions) { option in
                            MoonPlaceToggleRow(
                                auth: auth,
                                option: option,
                                items: items,
                                workingOptionID: workingOptionID,
                                isBusy: isBusy,
                                onToggle: onToggle,
                                onDisabledTap: { msg in
                                    disabledAlertText = msg
                                }
                            )
                        }
                    }
                }

                // Sticky-style User info block at the bottom
                MoonPlaceControlPanelUserBadge(auth: auth)
                    .padding(.top, 10)
                    .padding(.bottom, 20)
            }
            .padding(.horizontal, 20)
            .frame(maxWidth: 480)
        }
        .onAppear {
            Task {
                await auth.fetchGlobalSettings()
            }
        }
        .alert("Función no disponible", isPresented: Binding(
            get: { disabledAlertText != nil },
            set: { if !$0 { disabledAlertText = nil } }
        )) {
            Button("Entendido", role: .cancel) { }
        } message: {
            Text(disabledAlertText ?? "Esta función está desactivada por el momento.")
        }
    }
}

private struct MoonPlaceToggleRow: View {
    @ObservedObject var auth: MoonPlaceAuthStore
    let option: MoonPlacePatchConfig
    let items: [PatchLibraryItem]
    let workingOptionID: String?
    let isBusy: Bool
    let onToggle: (MoonPlacePatchConfig) -> Void
    let onDisabledTap: (String) -> Void
    
    @State private var isApplied: Bool = false
    @State private var refreshId = UUID()
    @ObservedObject private var theme = AccentColorStore.shared
    
    private var isDisabled: Bool {
        auth.isFeatureDisabled(option: option)
    }
    
    var body: some View {
        HStack(spacing: 14) {
            Image(systemName: isDisabled ? "pause.circle.fill" : "scope")
                .font(.system(size: 20, weight: .bold))
                .foregroundStyle(isDisabled ? Color.red.opacity(0.85) : theme.accentColor)
                .frame(width: 26, alignment: .center)
            
            VStack(alignment: .leading, spacing: 2) {
                Text(option.nombre)
                    .font(CobaltTypography.rowTitle)
                    .foregroundStyle(isDisabled ? Color.white.opacity(0.42) : .white)
                
                if isDisabled {
                    Text("Desactivado temporalmente")
                        .font(.system(size: 10, weight: .bold, design: .rounded))
                        .foregroundStyle(Color.red.opacity(0.85))
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            
            Button {
                if isDisabled {
                    let impact = UINotificationFeedbackGenerator()
                    impact.notificationOccurred(.warning)
                    onDisabledTap(auth.disabledFeatureMessage)
                    return
                }
                let impact = UIImpactFeedbackGenerator(style: isApplied ? .soft : .medium)
                impact.impactOccurred()
                onToggle(option)
            } label: {
                if workingOptionID == option.id {
                    ProgressView().tint(theme.accentColor)
                        .frame(width: 50, height: 28)
                } else if isDisabled {
                    ZStack {
                        Capsule()
                            .fill(Color(hex: "#1A1515").opacity(0.85))
                            .frame(width: 50, height: 28)
                            .overlay(Capsule().stroke(Color.red.opacity(0.4), lineWidth: 1))
                        
                        Image(systemName: "lock.fill")
                            .font(.system(size: 11, weight: .bold))
                            .foregroundStyle(Color.red.opacity(0.8))
                    }
                } else {
                    ZStack(alignment: isApplied ? .trailing : .leading) {
                        Capsule()
                            .fill(
                                isApplied
                                    ? AnyShapeStyle(theme.activeTabGradient)
                                    : AnyShapeStyle(LinearGradient(colors: [Color(hex: "#22252D"), Color(hex: "#181920")], startPoint: .top, endPoint: .bottom))
                            )
                            .frame(width: 50, height: 28)
                            .overlay(Capsule().stroke(isApplied ? theme.accentColor : Color(hex: "#353842"), lineWidth: 1))
                            .shadow(color: isApplied ? theme.accentGlow : Color.clear, radius: 4)

                        Circle()
                            .fill(Color.white)
                            .frame(width: 22, height: 22)
                            .padding(.horizontal, 3)
                            .shadow(color: Color.black.opacity(0.35), radius: 2)
                    }
                }
            }
            .disabled(isBusy || workingOptionID != nil)
            .buttonStyle(.plain)
        }
        .cobaltCard(cornerRadius: 16, innerPadding: 14)
        .opacity(isDisabled ? 0.72 : 1.0)
        .onAppear { checkStatus() }
        .onChange(of: workingOptionID) { _ in checkStatus() }
        .onChange(of: items.count) { _ in checkStatus() }
        .onChange(of: auth.disabledFeatures) { _ in checkStatus() }
        .onReceive(NotificationCenter.default.publisher(for: NSNotification.Name("ForceRefreshToggles"))) { _ in checkStatus() }
    }
    
    private func checkStatus() {
        Task {
            if let item = items.first(where: option.matches) {
                let projectID = item.id
                let applied = await Task.detached {
                    DevicePatchService.latestReceipt(projectID: projectID) != nil
                }.value
                await MainActor.run {
                    self.isApplied = applied
                    // Si el administrador apagó la función mientras estaba aplicada, auto-desactivarla de forma segura
                    if self.isDisabled && applied {
                        self.onToggle(self.option)
                    }
                }
            } else {
                await MainActor.run {
                    self.isApplied = false
                }
            }
        }
    }
}

private struct MoonPlacePatchInfoView: View {
    let option: MoonPlacePatchConfig
    let item: PatchLibraryItem?
    @ObservedObject private var theme = AccentColorStore.shared

    var body: some View {
        VStack(spacing: 18) {
            Image("CobaltLogo")
                .resizable()
                .scaledToFit()
                .frame(width: 90, height: 90)
                .clipShape(Circle())
                .moonGlow(theme.accentColor, radius: 8)

            Text(option.nombre).font(CobaltTypography.screenTitle)
            Text(item?.packageURL.lastPathComponent ?? "Package not loaded")
                .font(CobaltTypography.cardSubtitle)
                .multilineTextAlignment(.center)
                .foregroundStyle(.secondary)
            Text("Use the tile to apply the packaged patch or restore its original files.")
                .font(CobaltTypography.cardSubtitle)
                .multilineTextAlignment(.center)
                .foregroundStyle(.secondary)
        }
        .padding(32)
        .presentationDetents([.medium])
    }
}

private struct MoonPlaceField: View {
    let title: String
    @Binding var text: String
    let icon: String
    @ObservedObject private var theme = AccentColorStore.shared

    var body: some View {
        HStack {
            Image(systemName: icon)
                .foregroundStyle(theme.accentColor)
            TextField(title, text: $text)
                .font(CobaltTypography.cardTitle)
                .foregroundStyle(.white)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
        }
        .padding(14)
        .background(Color(hex: "#101116").opacity(0.85), in: RoundedRectangle(cornerRadius: 14))
        .overlay(RoundedRectangle(cornerRadius: 14).stroke(theme.borderGradient, lineWidth: 1.0))
        .shadow(color: theme.accentGlow, radius: 4)
    }
}

private struct MoonPlaceAccountBadge: View {
    @ObservedObject var auth: MoonPlaceAuthStore

    var body: some View {
        VStack(spacing: 12) {
            // Card 1: User & License status
            HStack(spacing: 16) {
                Circle()
                    .fill(Color(hex: "#281214"))
                    .frame(width: 48, height: 48)
                    .overlay(Circle().stroke(Color(hex: "#E53935").opacity(0.4), lineWidth: 1))
                    .overlay(
                        Image(systemName: "person.fill")
                            .font(.system(size: 20))
                            .foregroundStyle(Color(hex: "#FF5252"))
                    )
                
                VStack(alignment: .leading, spacing: 3) {
                    Text(auth.username.isEmpty ? "EA-8SM" : auth.username)
                        .font(CobaltTypography.cardTitle)
                        .foregroundStyle(.white)
                    Text("Licencia vinculada")
                        .font(CobaltTypography.cardSubtitle)
                        .foregroundStyle(Color(white: 0.65))
                }
                
                Spacer()
                
                HStack(spacing: 6) {
                    Circle()
                        .fill(Color(hex: "#22C55E"))
                        .frame(width: 6, height: 6)
                        .shadow(color: Color(hex: "#22C55E"), radius: 4)
                    Text("Activo")
                        .font(CobaltTypography.badgeText)
                        .foregroundStyle(Color(hex: "#22C55E"))
                }
                .padding(.horizontal, 12)
                .padding(.vertical, 7)
                .background(Color(hex: "#0A2012").opacity(0.85), in: Capsule())
                .overlay(Capsule().stroke(Color(hex: "#22C55E").opacity(0.6), lineWidth: 1))
            }
            .cobaltCard(cornerRadius: 18, innerPadding: 16)
            
            // Card 2: Expiration date & Remaining days
            HStack(spacing: 16) {
                Circle()
                    .fill(Color(hex: "#281214"))
                    .frame(width: 48, height: 48)
                    .overlay(Circle().stroke(Color(hex: "#E53935").opacity(0.4), lineWidth: 1))
                    .overlay(
                        Image(systemName: "calendar")
                            .font(.system(size: 20))
                            .foregroundStyle(Color(hex: "#FF5252"))
                    )
                
                VStack(alignment: .leading, spacing: 3) {
                    Text("Vence: " + auth.formattedExpiresAt)
                        .font(CobaltTypography.cardTitle)
                        .foregroundStyle(.white)
                    Text("Quedan \(auth.remainingDaysFormatted) días")
                        .font(CobaltTypography.cardSubtitle)
                        .foregroundStyle(Color(white: 0.65))
                }
                
                Spacer()
            }
            .cobaltCard(cornerRadius: 18, innerPadding: 16)
        }
    }
}

/// Compact user + expiry block shown at the bottom of the control panel (Matching Image 1).
private struct MoonPlaceControlPanelUserBadge: View {
    @ObservedObject var auth: MoonPlaceAuthStore
    @ObservedObject private var theme = AccentColorStore.shared

    var body: some View {
        HStack(spacing: 16) {
            // Left Column: User info
            HStack(spacing: 12) {
                Circle()
                    .fill(Color(hex: "#16171E"))
                    .frame(width: 42, height: 42)
                    .overlay(Circle().stroke(theme.borderGradient, lineWidth: 1.0))
                    .overlay(
                        Image(systemName: "person.fill")
                            .font(.system(size: 18))
                            .foregroundStyle(theme.accentColor)
                    )

                VStack(alignment: .leading, spacing: 2) {
                    Text(auth.username.isEmpty ? "EA-8SM" : auth.username)
                        .font(CobaltTypography.cardTitle)
                        .foregroundStyle(.white)
                    Text("Vence: " + auth.formattedExpiresAt)
                        .font(CobaltTypography.cardSubtitle)
                        .foregroundStyle(Color(white: 0.65))
                }
            }

            Spacer()

            // Vertical Accent Divider
            Rectangle()
                .fill(theme.dividerGradient)
                .frame(width: 1, height: 36)

            Spacer()

            // Right Column: Days remaining in large dynamic typography
            VStack(spacing: 0) {
                Text(auth.remainingDaysFormatted)
                    .font(CobaltTypography.statNumber)
                    .foregroundStyle(theme.textGradient)
                    .lineLimit(1)
                    .minimumScaleFactor(0.7)
                Text("días")
                    .font(CobaltTypography.statLabel)
                    .foregroundStyle(Color(white: 0.65))
            }
            .frame(minWidth: 80, alignment: .trailing)
        }
        .cobaltCard(cornerRadius: 18, innerPadding: 14)
    }
}

private struct MoonPlacePrimaryButton: ButtonStyle {
    @ObservedObject private var theme = AccentColorStore.shared

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(CobaltTypography.cardTitle.weight(.heavy))
            .foregroundStyle(Color.black)
            .frame(maxWidth: .infinity)
            .padding(16)
            .background(theme.activeTabGradient, in: RoundedRectangle(cornerRadius: 14))
            .shadow(color: theme.accentGlow, radius: 6, x: 0, y: 1)
            .scaleEffect(configuration.isPressed ? 0.98 : 1)
            .animation(.spring(response: 0.2), value: configuration.isPressed)
    }
}

// MARK: - Panel Settings Sheet

private struct MoonPlacePanelSettingsView: View {
    @ObservedObject var auth: MoonPlaceAuthStore
    let onExitPanel: () -> Void
    let onLogout: () -> Void
    let onImportPatches: () -> Void

    var body: some View {
        ZStack {
            // Background
            LinearGradient(
                colors: [Color(red: 0.02, green: 0.05, blue: 0.12), Color(red: 0.01, green: 0.02, blue: 0.06)],
                startPoint: .topLeading, endPoint: .bottomTrailing
            ).ignoresSafeArea()
            RadialGradient(colors: [AccentColorStore.shared.accentColor.opacity(0.25), Color.clear], center: .topLeading, startRadius: 0, endRadius: 250).ignoresSafeArea()

            VStack(spacing: 0) {
                // Handle
                Capsule()
                    .fill(Color.white.opacity(0.2))
                    .frame(width: 40, height: 4)
                    .padding(.top, 12)
                    .padding(.bottom, 24)

                ScrollView {
                    VStack(spacing: 20) {

                        // Header
                        VStack(spacing: 8) {
                            Image(systemName: "gearshape.2.fill")
                                .font(.system(size: 36))
                                .foregroundStyle(MoonPlaceTheme.accentBlue)
                                .padding(16)
                                .background(MoonPlaceTheme.accentBlue.opacity(0.12), in: Circle())

                            Text("Ajustes del panel")
                                .font(.system(size: 22, weight: .black, design: .rounded))
                                .foregroundStyle(.white)

                            // User info chip
                            HStack(spacing: 8) {
                                Image(systemName: "person.fill")
                                    .foregroundStyle(MoonPlaceTheme.accentBlue)
                                Text(auth.username.isEmpty ? "Usuario" : auth.username)
                                    .font(.caption.weight(.bold))
                                    .foregroundStyle(.white)
                                if let expiresAt = auth.expiresAt {
                                    let days = Calendar.current.dateComponents([.day], from: Date(), to: expiresAt).day ?? 0
                                    Text("· \(max(0, days)) días")
                                        .font(.caption)
                                        .foregroundStyle(.white.opacity(0.6))
                                }
                            }
                            .padding(.horizontal, 14)
                            .padding(.vertical, 8)
                            .background(Color.white.opacity(0.06), in: Capsule())
                        }
                        .padding(.bottom, 8)

                        Divider().overlay(Color.white.opacity(0.1))

                        // ACTION BUTTONS
                        VStack(spacing: 12) {

                            // Salir de la sección (back to profile picker)
                            Button(action: onExitPanel) {
                                HStack(spacing: 14) {
                                    ZStack {
                                        Circle().fill(MoonPlaceTheme.accentBlue.opacity(0.15)).frame(width: 44, height: 44)
                                        Image(systemName: "arrow.left.circle.fill")
                                            .font(.title2)
                                            .foregroundStyle(MoonPlaceTheme.accentBlue)
                                    }
                                    VStack(alignment: .leading, spacing: 2) {
                                        Text("Salir de la sección")
                                            .font(.body.weight(.bold))
                                            .foregroundStyle(.white)
                                        Text("Volver a la selección de perfil")
                                            .font(.caption)
                                            .foregroundStyle(.white.opacity(0.6))
                                    }
                                    Spacer()
                                    Image(systemName: "chevron.right")
                                        .font(.caption.weight(.bold))
                                        .foregroundStyle(.white.opacity(0.3))
                                }
                                .padding(16)
                                .background(Color.white.opacity(0.06), in: RoundedRectangle(cornerRadius: 14))
                                .overlay(RoundedRectangle(cornerRadius: 14).stroke(MoonPlaceTheme.accentBlue.opacity(0.3), lineWidth: 1))
                            }
                            .buttonStyle(.plain)

                            // Importar parches
                            Button(action: onImportPatches) {
                                HStack(spacing: 14) {
                                    ZStack {
                                        Circle().fill(Color.purple.opacity(0.15)).frame(width: 44, height: 44)
                                        Image(systemName: "square.and.arrow.down.fill")
                                            .font(.title2)
                                            .foregroundStyle(Color.purple)
                                    }
                                    VStack(alignment: .leading, spacing: 2) {
                                        Text("Importar parches")
                                            .font(.body.weight(.bold))
                                            .foregroundStyle(.white)
                                        Text("Administrar paquetes .3105")
                                            .font(.caption)
                                            .foregroundStyle(.white.opacity(0.6))
                                    }
                                    Spacer()
                                    Image(systemName: "chevron.right")
                                        .font(.caption.weight(.bold))
                                        .foregroundStyle(.white.opacity(0.3))
                                }
                                .padding(16)
                                .background(Color.white.opacity(0.06), in: RoundedRectangle(cornerRadius: 14))
                                .overlay(RoundedRectangle(cornerRadius: 14).stroke(Color.purple.opacity(0.3), lineWidth: 1))
                            }
                            .buttonStyle(.plain)
                        }

                        Divider().overlay(Color.white.opacity(0.08))

                        // DANGER ZONE
                        Button(action: onLogout) {
                            HStack(spacing: 14) {
                                ZStack {
                                    Circle().fill(Color.red.opacity(0.15)).frame(width: 44, height: 44)
                                    Image(systemName: "rectangle.portrait.and.arrow.right.fill")
                                        .font(.title2)
                                        .foregroundStyle(Color.red)
                                }
                                VStack(alignment: .leading, spacing: 2) {
                                    Text("Cerrar sesión")
                                        .font(.body.weight(.bold))
                                        .foregroundStyle(Color.red)
                                    Text("Elimina la sesión guardada")
                                        .font(.caption)
                                        .foregroundStyle(Color.red.opacity(0.7))
                                }
                                Spacer()
                                Image(systemName: "chevron.right")
                                    .font(.caption.weight(.bold))
                                    .foregroundStyle(Color.red.opacity(0.4))
                            }
                            .padding(16)
                            .background(Color.red.opacity(0.06), in: RoundedRectangle(cornerRadius: 14))
                            .overlay(RoundedRectangle(cornerRadius: 14).stroke(Color.red.opacity(0.3), lineWidth: 1))
                        }
                        .buttonStyle(.plain)

                        // Footer version
                        Text("COBALT V6 · Versión 6.0")
                            .font(.system(size: 10, weight: .medium))
                            .foregroundStyle(.white.opacity(0.3))
                            .padding(.top, 8)
                    }
                    .padding(.horizontal, 24)
                    .padding(.bottom, 40)
                }
            }
        }
        .presentationDetents([.fraction(0.65)])
        .presentationDragIndicator(.hidden)
    }
}

private struct MoonPlaceAnnouncementModal: View {
    let message: String
    let level: String
    let onDismiss: () -> Void
    
    var iconName: String {
        switch level {
        case "danger": return "exclamationmark.triangle.fill"
        case "success": return "checkmark.seal.fill"
        default: return "info.circle.fill"
        }
    }
    
    var iconColor: Color {
        switch level {
        case "danger": return .red
        case "success": return .green
        default: return MoonPlaceTheme.accentBlue
        }
    }
    
    var title: String {
        switch level {
        case "danger": return "¡ATENCIÓN!"
        case "success": return "¡BUENAS NOTICIAS!"
        default: return "ANUNCIO DEL SERVIDOR"
        }
    }

    var body: some View {
        ZStack {
            Color.black.opacity(0.8)
                .ignoresSafeArea()
                .blur(radius: 10)
            
            VStack(spacing: 24) {
                Image(systemName: iconName)
                    .font(.system(size: 48, weight: .black))
                    .foregroundStyle(iconColor)
                    .shadow(color: iconColor.opacity(0.5), radius: 10, x: 0, y: 5)
                
                Text(title)
                    .font(.title2.weight(.black))
                    .foregroundStyle(.white)
                    .tracking(2)
                
                Text(message)
                    .font(.body.weight(.medium))
                    .foregroundStyle(MoonPlaceTheme.textSecondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
                
                Button(action: onDismiss) {
                    Text("ENTENDIDO")
                        .font(.headline.weight(.black))
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(iconColor, in: RoundedRectangle(cornerRadius: 16))
                        .shadow(color: iconColor.opacity(0.3), radius: 8, x: 0, y: 4)
                }
                .buttonStyle(.plain)
                .padding(.top, 8)
            }
            .padding(32)
            .background(MoonPlaceTheme.surface, in: RoundedRectangle(cornerRadius: 24))
            .overlay(RoundedRectangle(cornerRadius: 24).stroke(MoonPlaceTheme.border, lineWidth: 1))
            .padding(24)
            .frame(maxWidth: 400)
        }
        .zIndex(100)
        .transition(.opacity.combined(with: .scale(scale: 0.9)))
    }
}




















// --- V5 INJECTED COMPONENTS ---


import SwiftUI
import Combine

// MARK: - Appearance & Color Picker View











import SwiftUI

struct CobaltColorPickerView: View {
    @ObservedObject private var store = AccentColorStore.shared
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject private var patchStore: PatchProjectStore

    @State private var selectedTab: Int = 0 // 0 = Acento, 1 = Fondo
    @State private var isRestoringAll = false
    @State private var showRestoreConfirmation = false
    @State private var showRestoreSuccess = false
    @AppStorage("autoDisableAims") private var autoDisableAims = false

    private let columns = Array(repeating: GridItem(.flexible(), spacing: 14), count: 5)

    var body: some View {
        NavigationStack {
            ZStack {
                store.bgColor.ignoresSafeArea()

                VStack(spacing: 24) {
                    Picker("Ajuste", selection: $selectedTab) {
                        Text("Color Acento").tag(0)
                        Text("Color Fondo").tag(1)
                    }
                    .pickerStyle(.segmented)
                    .padding(.horizontal, 24)

                    // Preview card
                    previewCard

                    // Color grid
                    ScrollView {
                        LazyVGrid(columns: columns, spacing: 16) {
                            let items = selectedTab == 0 ? CobaltColorPreset.presets : CobaltColorPreset.bgPresets
                            ForEach(items) { preset in
                                colorCircle(preset, isBg: selectedTab == 1)
                            }
                        }
                        .padding(.horizontal, 24)
                        .padding(.bottom, 16)
                        
                        Divider()
                            .background(Color.white.opacity(0.1))
                            .padding(.horizontal, 24)
                            .padding(.vertical, 16)
                        
                        emergencyRestoreButton
                        
                        // Toggle Modo Seguro
                        Toggle("Auto-Desactivar Aims (12s)", isOn: $autoDisableAims)
                            .font(.subheadline.weight(.bold))
                            .foregroundStyle(.white)
                            .toggleStyle(SwitchToggleStyle(tint: store.accentColor))
                            .padding(16)
                            .background(Color(hex: "#1A1D24"), in: RoundedRectangle(cornerRadius: 14))
                            .overlay(RoundedRectangle(cornerRadius: 14).stroke(Color.white.opacity(0.1), lineWidth: 1))
                            .padding(.horizontal, 20)
                            .padding(.bottom, 16)
                            
                        // WhatsApp Support Button
                        Button {
                            let impact = UIImpactFeedbackGenerator(style: .light)
                            impact.impactOccurred()
                            if let url = URL(string: "https://chat.whatsapp.com/LVO5WgrrGqM9KrFy3rH0BS") {
                                UIApplication.shared.open(url)
                            }
                        } label: {
                            HStack {
                                Image(systemName: "message.fill")
                                    .foregroundStyle(Color.green)
                                Text("Comunidad de Soporte (WhatsApp)")
                                    .font(.subheadline.weight(.semibold))
                                    .foregroundStyle(.white)
                                Spacer()
                                Image(systemName: "chevron.right")
                                    .font(.system(size: 12, weight: .bold))
                                    .foregroundStyle(Color(hex: "#9299A6"))
                            }
                            .padding(16)
                            .background(Color.green.opacity(0.1), in: RoundedRectangle(cornerRadius: 14))
                            .overlay(RoundedRectangle(cornerRadius: 14).stroke(Color.green.opacity(0.2), lineWidth: 1))
                        }
                        .buttonStyle(.plain)
                        .padding(.horizontal, 20)
                        .padding(.bottom, 30)
                    }
                }
                .padding(.top, 20)
            }
            .navigationTitle("Apariencia")
            .navigationBarTitleDisplayMode(.inline)
            .toolbarColorScheme(.dark, for: .navigationBar)
            .toolbarBackground(Color(hex: "#111318"), for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Listo") { dismiss() }
                        .foregroundStyle(store.accentColor)
                        .fontWeight(.semibold)
                }
            }
            .alert("Modo de Emergencia", isPresented: $showRestoreConfirmation) {
                Button("Cancelar", role: .cancel) { }
                Button("Restaurar Todo", role: .destructive) {
                    performEmergencyRestore()
                }
            } message: {
                Text("¿Estás seguro de que deseas forzar la restauración? Esto desactivará todas las opciones actuales y devolverá los archivos del juego a su estado original.\n\nÚsalo solo si los parches se han quedado atascados.")
            }
            .alert("Restauración Completada", isPresented: $showRestoreSuccess) {
                Button("OK", role: .cancel) { }
            } message: {
                Text("Todos los archivos han sido restaurados a su estado original.")
            }
        }
    }
    
    private var emergencyRestoreButton: some View {
        Button {
            showRestoreConfirmation = true
        } label: {
            HStack(spacing: 12) {
                if isRestoringAll {
                    ProgressView()
                        .tint(.red)
                } else {
                    Image(systemName: "exclamationmark.triangle.fill")
                        .foregroundStyle(.red)
                }
                
                VStack(alignment: .leading, spacing: 2) {
                    Text("Limpiar Parches Activos")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundStyle(.red)
                    
                    Text("Restaura los archivos originales si algo falla.")
                        .font(.system(size: 11, weight: .medium))
                        .foregroundStyle(Color(hex: "#9299A6"))
                }
                Spacer()
                
                Image(systemName: "chevron.right")
                    .font(.system(size: 12, weight: .bold))
                    .foregroundStyle(Color(hex: "#9299A6"))
            }
            .padding(16)
            .background(
                RoundedRectangle(cornerRadius: 14, style: .continuous)
                    .fill(Color.red.opacity(0.08))
                    .overlay(
                        RoundedRectangle(cornerRadius: 14, style: .continuous)
                            .strokeBorder(Color.red.opacity(0.2), lineWidth: 1)
                    )
            )
            .padding(.horizontal, 20)
            .padding(.bottom, 24)
        }
        .buttonStyle(.plain)
        .disabled(isRestoringAll)
    }
    
    private func performEmergencyRestore() {
        isRestoringAll = true
        Task.detached(priority: .userInitiated) {
            DevicePatchService.restoreAllActive()
            await MainActor.run {
                isRestoringAll = false
                showRestoreSuccess = true
                self.patchStore.reload()
                NotificationCenter.default.post(name: NSNotification.Name("ForceRefreshToggles"), object: nil)
            }
        }
    }

    private var previewCard: some View {
        VStack(spacing: 12) {
            HStack(spacing: 12) {
                // Simulated button
                HStack(spacing: 8) {
                    Image(systemName: "checkmark.shield.fill")
                        .font(.system(size: 15, weight: .semibold))
                    Text("COBALT V6")
                        .font(.system(size: 14, weight: .bold))
                }
                .foregroundStyle(.black)
                .padding(.horizontal, 18)
                .padding(.vertical, 10)
                .background(
                    RoundedRectangle(cornerRadius: 12, style: .continuous)
                        .fill(store.accentColor)
                )

                // Simulated toggle
                HStack(spacing: 6) {
                    Circle()
                        .fill(store.accentColor)
                        .frame(width: 8, height: 8)
                    Text("Online")
                        .font(.caption.weight(.medium))
                        .foregroundStyle(store.accentColor)
                }
                .padding(.horizontal, 12)
                .padding(.vertical, 8)
                .background(
                    RoundedRectangle(cornerRadius: 10, style: .continuous)
                        .fill(store.accentColor.opacity(0.12))
                        .overlay(
                            RoundedRectangle(cornerRadius: 10, style: .continuous)
                                .strokeBorder(store.accentColor.opacity(0.3), lineWidth: 1)
                        )
                )

                Spacer()
            }

            HStack(spacing: 0) {
                Text(selectedTab == 0 ? "Acento: " : "Fondo: ")
                    .font(.caption)
                    .foregroundStyle(Color(hex: "#9299A6"))
                Text(selectedTab == 0 ? store.current.name : store.currentBg.name)
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(store.accentColor)
                Spacer()
            }
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .fill(store.bgColor)
                .overlay(
                    RoundedRectangle(cornerRadius: 14, style: .continuous)
                        .strokeBorder(store.accentColor.opacity(0.25), lineWidth: 1)
                )
        )
        .padding(.horizontal, 20)
        .animation(.easeInOut(duration: 0.2), value: store.current.id)
        .animation(.easeInOut(duration: 0.2), value: store.currentBg.id)
    }

    private func colorCircle(_ preset: CobaltColorPreset, isBg: Bool) -> some View {
        let isSelected = isBg ? (store.currentBg.id == preset.id) : (store.current.id == preset.id)

        return Button {
            withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                if isBg {
                    store.selectBg(preset)
                } else {
                    store.select(preset)
                }
            }
        } label: {
            VStack(spacing: 6) {
                ZStack {
                    if isSelected {
                        Circle()
                            .fill(preset.color.opacity(0.25))
                            .frame(width: 56, height: 56)
                    }

                    Circle()
                        .fill(preset.color)
                        .frame(width: 44, height: 44)
                        .overlay(
                            Circle()
                                .strokeBorder(
                                    isSelected ? Color.white.opacity(0.9) : Color.white.opacity(isBg ? 0.2 : 0.08),
                                    lineWidth: isSelected ? 2.5 : 1
                                )
                        )
                        .shadow(color: preset.color.opacity(isSelected ? 0.6 : 0.15), radius: isSelected ? 10 : 4)
                        .scaleEffect(isSelected ? 1.1 : 1.0)

                    if isSelected {
                        Image(systemName: "checkmark")
                            .font(.system(size: 13, weight: .bold))
                            .foregroundStyle(isBg ? store.accentColor : .white)
                    }
                }
                .frame(width: 56, height: 56)

                Text(preset.name)
                    .font(.system(size: 9.5, weight: isSelected ? .semibold : .regular))
                    .foregroundStyle(isSelected ? (isBg ? .white : preset.color) : Color(hex: "#9299A6"))
                    .lineLimit(1)
                    .minimumScaleFactor(0.7)
            }
        }
        .buttonStyle(.plain)
        .animation(.spring(response: 0.3, dampingFraction: 0.7), value: isSelected)
    }
}



