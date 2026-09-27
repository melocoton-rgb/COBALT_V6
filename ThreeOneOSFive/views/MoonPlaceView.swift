import SwiftUI

enum MoonPlaceMode: String, CaseIterable, Identifiable {
    case v1f = "FREE FIRE TH"
    case v2fx = "FREE FIRE MAX"

    var id: String { rawValue }
    
    var imageName: String {
        self == .v1f ? "FFNormal" : "FFMax"
    }
}

enum MoonPlaceCategory: String, CaseIterable, Identifiable {
    case aimbot = "AIMBOT"
    case hologramas = "HOLO ARMAS"
    case esp = "ESP"
    case hologramaPersonaje = "HOLO PJ"
    var id: String { rawValue }
}

struct MoonPlacePatchConfig: Identifiable {
    let id: String
    let nombre: String
    let categoria: MoonPlaceCategory
    let archivo: String
    let icon: String
    let mode: MoonPlaceMode

    func matches(_ item: PatchLibraryItem) -> Bool {
        return item.packageURL.lastPathComponent.caseInsensitiveCompare(archivo) == .orderedSame
    }
}

enum MoonPlaceCatalog {
    static let patches: [MoonPlacePatchConfig] = [
        // FREE FIRE TH
        .init(id: "v1f-aimbot-cabeza", nombre: "AIMBOT CABEZA (ANTENA)", categoria: .aimbot, archivo: "AIMBOT CABEZA - ANTENA FFTH.3105", icon: "scope", mode: .v1f),
        .init(id: "v1f-aimbot-cabeza-sa", nombre: "AIMBOT CABEZA (SIN ANTENA)", categoria: .aimbot, archivo: "AIMBOT CABEZA SIN ANTENA FFTH.3105", icon: "scope", mode: .v1f),
        
        .init(id: "v1f-aimbot-cuello", nombre: "AIMBOT CUELLO (ANTENA)", categoria: .aimbot, archivo: "AIMBOT CUELLO - ANTENA FFTH.3105", icon: "scope", mode: .v1f),
        .init(id: "v1f-aimbot-cuello-sa", nombre: "AIMBOT CUELLO (SIN ANTENA)", categoria: .aimbot, archivo: "AIMBOT CUELLO SN ANTENA FFTH.3105", icon: "scope", mode: .v1f),
        
        .init(id: "v1f-aimbot-drag", nombre: "AIMBOT DRAG (ANTENA)", categoria: .aimbot, archivo: "AIMBOT DRAG - ANTENA FFTH.3105", icon: "scope", mode: .v1f),
        .init(id: "v1f-aimbot-drag-sa", nombre: "AIMBOT DRAG (SIN ANTENA)", categoria: .aimbot, archivo: "AIMBOT DRAG SIN ANTENA FFTH.3105", icon: "scope", mode: .v1f),
        
        .init(id: "v1f-aimbot-pecho", nombre: "AIMBOT PECHO (ANTENA)", categoria: .aimbot, archivo: "AIMBOT PECHO - ANTENA FFTH.3105", icon: "scope", mode: .v1f),
        .init(id: "v1f-aimbot-pecho-sa", nombre: "AIMBOT PECHO (SIN ANTENA)", categoria: .aimbot, archivo: "AIMBOT PECHO SN ANTENA  FFTH.3105", icon: "scope", mode: .v1f),
        
        .init(id: "v1f-holo-rgb-1", nombre: "HOLOGRAMA (RGB 1)", categoria: .hologramas, archivo: "HOLOGRAMA RGB 1 FFTH.3105", icon: "eye.circle.fill", mode: .v1f),
        .init(id: "v1f-holo-rgb-2", nombre: "HOLOGRAMA (RGB 2)", categoria: .hologramas, archivo: "HOLOGRAMA RGB 2 FFTH.3105", icon: "eye.circle.fill", mode: .v1f),
        .init(id: "v1f-holo-rgb-3", nombre: "HOLOGRAMA (RGB 3)", categoria: .hologramas, archivo: "HOLOGRAMA RGB 3 FFTH.3105", icon: "eye.circle.fill", mode: .v1f),
        
        .init(id: "v1f-holo-pj", nombre: "HOLOGRAMA PJ", categoria: .hologramaPersonaje, archivo: "HOLOGRAMA PERSONAJE FFTH.3105", icon: "person.crop.circle.fill", mode: .v1f),
        .init(id: "v1f-holo-pj2", nombre: "HOLOGRAMA PJ 2", categoria: .hologramaPersonaje, archivo: "HOLOGRAMA PERSONAJE2 FFTH.3105", icon: "person.crop.circle.fill", mode: .v1f),
        

          // FREE FIRE MAX
        .init(id: "v2fx-aimbot-cabeza", nombre: "AIMBOT CABEZA (ANTENA)", categoria: .aimbot, archivo: "AIMBOT CABEZA - ANTENA FFMAX.3105", icon: "scope", mode: .v2fx),
        .init(id: "v2fx-aimbot-cabeza-sa", nombre: "AIMBOT CABEZA (SIN ANTENA)", categoria: .aimbot, archivo: "AIMBOT CABEZA SIN ANTENA FFMAX.3105", icon: "scope", mode: .v2fx),
        
        .init(id: "v2fx-aimbot-cuello", nombre: "AIMBOT CUELLO (ANTENA)", categoria: .aimbot, archivo: "AIMBOT CUELLO - ANTENA FFMAX.3105", icon: "scope", mode: .v2fx),
        .init(id: "v2fx-aimbot-cuello-sa", nombre: "AIMBOT CUELLO (SIN ANTENA)", categoria: .aimbot, archivo: "AIMBOT CUELLO SN ANTENA FFMAX.3105", icon: "scope", mode: .v2fx),
        
        .init(id: "v2fx-aimbot-drag", nombre: "AIMBOT DRAG (ANTENA)", categoria: .aimbot, archivo: "AIMBOT DRAG - ANTENA FFMAX.3105", icon: "scope", mode: .v2fx),
        .init(id: "v2fx-aimbot-drag-sa", nombre: "AIMBOT DRAG (SIN ANTENA)", categoria: .aimbot, archivo: "AIMBOT DRAG SIN ANTENA FFMAX.3105", icon: "scope", mode: .v2fx),
        
        .init(id: "v2fx-aimbot-pecho", nombre: "AIMBOT PECHO (ANTENA)", categoria: .aimbot, archivo: "AIMBOT PECHO - ANTENA FFMAX.3105", icon: "scope", mode: .v2fx),
        
        .init(id: "v2fx-holo-armas-bordes", nombre: "HOLO ARMAS (BORDES)", categoria: .hologramas, archivo: "HOLO ARMAS BORDES FFMAX.3105", icon: "eye.circle.fill", mode: .v2fx),
        .init(id: "v2fx-holo-armas-bordes-nuevo", nombre: "HOLO ARMAS (BORDES NUEVO)", categoria: .hologramas, archivo: "HOLOGRAMA ARMAS BORDES FFMAX.3105", icon: "eye.circle.fill", mode: .v2fx),
        
        .init(id: "v2fx-holo-rgb-1", nombre: "HOLOGRAMA (RGB 1)", categoria: .hologramas, archivo: "HOLOGRAMA RGB 1 FFMAX.3105", icon: "eye.circle.fill", mode: .v2fx),
        .init(id: "v2fx-holo-rgb-2", nombre: "HOLOGRAMA (RGB 2)", categoria: .hologramas, archivo: "HOLOGRAMA RGB 2 FFMAX.3105", icon: "eye.circle.fill", mode: .v2fx),
        .init(id: "v2fx-holo-rgb-3", nombre: "HOLOGRAMA (RGB 3)", categoria: .hologramas, archivo: "HOLOGRAMA RGB 3 FFMAX.3105", icon: "eye.circle.fill", mode: .v2fx),
        
        .init(id: "v2fx-holo-pj", nombre: "HOLOGRAMA PJ", categoria: .hologramaPersonaje, archivo: "HOLOGRAMA  PERSONAJES FFMAX.3105", icon: "person.crop.circle.fill", mode: .v2fx)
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
    /// URL de descarga cuando la clave requiere actualizar la app.
    @Published var patchKey: String?
    @Published var catalogUrl: String?
    @Published var loginUpdateUrl: String?
    /// UID del documento en Firestore (= el ID real del doc de licencia).
    /// Se obtiene del JWT del custom token y se usa en checkAccess() para
    /// construir el path correcto a /keys/{uid}.
    private var firestoreDocUID: String = ""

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
        guard let idToken = FirebaseTokenStore.load(service: "moon.place.firebase.id-token", account: username) else { return }
        
        var request = URLRequest(url: docURL, cachePolicy: .reloadIgnoringLocalCacheData, timeoutInterval: 10)
        request.httpMethod = "GET"
        request.setValue("Bearer \(idToken)", forHTTPHeaderField: "Authorization")
        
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
                }
            }
        } catch {
            print("Failed to fetch global settings:", error)
        }
        
        // Fetch appConfig for Cloud Patches
        guard let configURL = URL(string: "https://firestore.googleapis.com/v1/projects/keyoutsystem-358ef/databases/(default)/documents/settings/appConfig") else { return }
        var reqConfig = URLRequest(url: configURL, cachePolicy: .reloadIgnoringLocalCacheData, timeoutInterval: 10)
        reqConfig.httpMethod = "GET"
        guard let idToken = FirebaseTokenStore.load(service: "moon.place.firebase.id-token", account: username) else { return }
        reqConfig.setValue("Bearer \(idToken)", forHTTPHeaderField: "Authorization")
        do {
            let (data, res) = try await URLSession.shared.data(for: reqConfig)
            if let httpRes = res as? HTTPURLResponse, httpRes.statusCode == 200,
               let json = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
               let fields = json["fields"] as? [String: Any] {
                await MainActor.run {
                    if let pKey = fields["patchKey"] as? [String: Any], let str = pKey["stringValue"] as? String {
                        self.patchKey = str
                    }
                    if let cUrl = fields["catalogUrl"] as? [String: Any], let str = cUrl["stringValue"] as? String {
                        self.catalogUrl = str
                    }
                }
            }
        } catch {
            print("Failed to fetch appConfig:", error)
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
    @StateObject private var cloudPatchManager = CloudPatchManager.shared

    // Heartbeat timer (5 minutos = 300 segundos)
    let heartbeatTimer = Timer.publish(every: 300, on: .main, in: .common).autoconnect()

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
                MoonPlaceModeView(auth: auth, selectedMode: $selectedMode)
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
            
            if cloudPatchManager.isDownloading {
                ZStack {
                    Color.black.opacity(0.8).ignoresSafeArea()
                    VStack(spacing: 20) {
                        ProgressView(value: cloudPatchManager.downloadProgress, total: 1.0)
                            .progressViewStyle(.linear)
                            .tint(MoonPlaceTheme.accentBlue)
                            .frame(width: 200)
                        
                        Text("Sincronizando parches desde la nube...")
                            .font(.subheadline.weight(.semibold))
                            .foregroundStyle(.white)
                    }
                    .padding(30)
                    .background(Color(hex: "#1A1D24"), in: RoundedRectangle(cornerRadius: 20))
                    .overlay(RoundedRectangle(cornerRadius: 20).stroke(Color.white.opacity(0.1), lineWidth: 1))
                }
                .transition(.opacity)
                .zIndex(100)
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
        .onChange(of: auth.isAuthenticated) { authenticated in
            if authenticated, let cUrl = auth.catalogUrl, let pKey = auth.patchKey {
                Task {
                    try? await CloudPatchManager.shared.syncCloudPatches(catalogUrl: cUrl, patchKey: pKey, store: patchStore)
                }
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
                Task { await auth.fetchGlobalSettings() }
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
        let validNames = ["COBALT", "COBALT V5.2", "COBALT V5.2", "COBALT V5.2"]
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
    @ObservedObject private var store = AccentColorStore.shared
    var body: some View {
        ZStack {
            store.bgColor
                .ignoresSafeArea()
        }
    }
}

private struct MoonPlaceLoginView: View {
    @ObservedObject var auth: MoonPlaceAuthStore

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
                  .frame(width: 130, height: 130)
                  .clipShape(Circle())

            Text("WELCOME TO COBALT")
                .font(.system(size: 26, weight: .black, design: .rounded))
                .foregroundStyle(MoonPlaceTheme.textPrimary)

              Text("Secure access to your control system")
                  .font(.subheadline)
                  .foregroundStyle(MoonPlaceTheme.textSecondary)
                  .tracking(1)
                .multilineTextAlignment(.center)

            VStack(spacing: 12) {
                MoonPlaceField(title: "LICENSE KEY", text: $key, icon: "key.fill")
            }

            if auth.isRestoring {
                HStack(spacing: 8) {
                    ProgressView().tint(.white)
                    Text("RESTORING SESSION...")
                        .font(.caption.weight(.bold))
                        .foregroundStyle(.white.opacity(0.8))
                }
            }

            Button {
                if rememberKey { savedLicenseKey = key } else { savedLicenseKey = "" }
                auth.login(key: key)
            } label: {
                if auth.isWorking {
                    ProgressView().tint(.white)
                } else {
                    Text("LOGIN")
                }
            }
                .buttonStyle(MoonPlacePrimaryButton())
                .disabled(auth.isWorking || auth.isRestoring)

            Toggle("Remember License Key", isOn: $rememberKey)
                .font(.caption.weight(.bold))
                .foregroundStyle(.white.opacity(0.8))
                .toggleStyle(SwitchToggleStyle(tint: MoonPlaceTheme.accentBlue))
                .padding(.top, 16)
                .padding(.horizontal, 4)
            
            if let error = auth.errorMessage { Text(error).font(.caption).foregroundStyle(.red.opacity(0.9)).multilineTextAlignment(.center) }
        }
        .padding(28)
        .frame(maxWidth: 430)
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

    var body: some View {
        VStack(spacing: 24) {
            
            VStack(spacing: 8) {
                Image("CobaltLogo")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 100, height: 100)
                    .clipShape(Circle())
                    .padding(.bottom, 8)
                
                Text("PERFILES COBALT")
                    .font(.system(size: 26, weight: .black, design: .rounded))
                    .foregroundStyle(MoonPlaceTheme.textPrimary)
                    .tracking(1)
                
                Text("Selecciona tu versión del juego")
                    .font(.subheadline)
                    .foregroundStyle(MoonPlaceTheme.textSecondary)
            }
            .padding(.bottom, 10)
            
            VStack(spacing: 16) {
                ForEach(MoonPlaceMode.allCases) { mode in
                    Button { 
                        let impact = UIImpactFeedbackGenerator(style: .light)
                        impact.impactOccurred()
                        selectedMode = mode 
                    } label: {
                        HStack(spacing: 16) {
                            Image(mode.imageName)
                                .resizable()
                                .scaledToFit()
                                .frame(width: 44, height: 44)
                                .clipShape(Circle())
                            
                            VStack(alignment: .leading, spacing: 4) {
                                Text(mode.rawValue)
                                    .font(.headline.weight(.black))
                                    .foregroundStyle(.white)
                                
                                Text("Abrir panel de control")
                                    .font(.caption2)
                                    .foregroundStyle(.white.opacity(0.6))
                            }
                            Spacer()
                            
                            Image(systemName: "chevron.right")
                                .font(.body.weight(.bold))
                                .foregroundStyle(MoonPlaceTheme.accentBlue)
                        }
                        .padding(20)
                        .background(MoonPlaceTheme.surface, in: RoundedRectangle(cornerRadius: 16))
                        .overlay(RoundedRectangle(cornerRadius: 16).stroke(MoonPlaceTheme.border, lineWidth: 1))
                    }
                    .buttonStyle(.plain)
                }
            }
            
            MoonPlaceAccountBadge(auth: auth)
                .padding(.top, 4)
            
            Spacer()

            VStack(spacing: 4) {
                Text("ENYELL TOOLS Y ALEX LANDS")
                    .font(.caption.weight(.heavy))
                Text("Enyell Dev")
                    .font(.caption2.weight(.medium))
                Text("Systems Developer & Designer")
                    .font(.caption2.weight(.medium))
                Text("COBALT V5.2 · Versión 5.2")
                    .font(.system(size: 10, weight: .medium))
                    .padding(.top, 4)
            }
            .foregroundStyle(.white.opacity(0.6))
            .padding(.bottom, 20)
        }
        .padding(28)
        .frame(maxWidth: 500)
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

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                // Header navigation
                HStack {
                    Button(action: onBack) { 
                        Image(systemName: "chevron.left")
                            .font(.title3.weight(.bold))
                            .frame(width: 44, height: 44)
                            .background(Color.white.opacity(0.1), in: Circle())
                    }
                    Spacer()
                    VStack(spacing: 4) {
                        Image("CobaltLogo")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 54, height: 54)
                            .clipShape(Circle())
                        Text("COBALT")
                            .font(.system(size: 13, weight: .black, design: .rounded))
                            .tracking(2)
                    }
                    Spacer()
                    
                    // Settings button
                    Button {
                        onColorPicker()
                    } label: {
                        ZStack {
                            Circle()
                                .fill(AccentColorStore.shared.accentColor.opacity(0.15))
                                .frame(width: 44, height: 44)
                            Image(systemName: "gearshape.fill")
                                .font(.system(size: 18, weight: .medium))
                                .foregroundStyle(AccentColorStore.shared.accentColor)
                        }
                    }
                    .buttonStyle(.plain)
                }
                .foregroundStyle(.white)
                
                VStack(spacing: 6) {
                    Text("Panel de control")
                        .font(.system(size: 22, weight: .black, design: .rounded))
                        .foregroundStyle(MoonPlaceTheme.textPrimary)
                    
                    HStack {
                        Circle().fill(MoonPlaceTheme.accentBlue).frame(width: 6, height: 6)
                        Text(mode.rawValue)
                            .font(.subheadline.weight(.bold))
                            .foregroundStyle(MoonPlaceTheme.accentBlue)
                    }
                }
                
                // Status Section
                HStack {
                    Circle().fill(Color.green).frame(width: 6, height: 6)
                    Text("Sistema en línea")
                        .font(.caption)
                        .foregroundStyle(MoonPlaceTheme.textSecondary)
                }
                .padding(.bottom, 8)

                // Custom Tab Bar
                HStack(spacing: 0) {
                    ForEach(MoonPlaceCategory.allCases) { tab in
                        Button {
                            let impact = UIImpactFeedbackGenerator(style: .light)
                            impact.impactOccurred()
                            withAnimation(.easeInOut(duration: 0.2)) {
                                activeTab = tab
                            }
                        } label: {
                            Text(tab.rawValue)
                                .font(.caption.weight(.bold))
                                .foregroundStyle(activeTab == tab ? .white : .white.opacity(0.7))
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 12)
                                .background(activeTab == tab ? MoonPlaceTheme.accentBlue : Color.clear)
                                .clipShape(RoundedRectangle(cornerRadius: 12))
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(4)
                .background(MoonPlaceTheme.surfaceSecondary, in: RoundedRectangle(cornerRadius: 16))
                .overlay(RoundedRectangle(cornerRadius: 16).stroke(MoonPlaceTheme.border, lineWidth: 1))
                .padding(.top, 8)
                .padding(.bottom, 8)

                // List of options for the active tab
                VStack(spacing: 12) {
                    let visibleOptions = CloudPatchManager.shared.dynamicPatches.filter { $0.mode == mode && $0.categoria == activeTab }
                    if visibleOptions.isEmpty {
                        Text("No hay opciones disponibles")
                            .font(.subheadline)
                            .foregroundStyle(.white.opacity(0.5))
                            .padding()
                    } else {
                        ForEach(visibleOptions) { option in
                            MoonPlaceToggleRow(option: option, items: items, workingOptionID: workingOptionID, isBusy: isBusy, onToggle: onToggle)
                        }
                    }
                }

                // User info block at the bottom
                MoonPlaceControlPanelUserBadge(auth: auth)
                    .padding(.top, 16)
            }
            .padding(24)
        }
    }
}

private struct MoonPlaceToggleRow: View {
    let option: MoonPlacePatchConfig
    let items: [PatchLibraryItem]
    let workingOptionID: String?
    let isBusy: Bool
    let onToggle: (MoonPlacePatchConfig) -> Void
    
    @State private var isApplied: Bool = false
    @State private var refreshId = UUID()
    
    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: option.icon)
                .font(.title2)
                .foregroundStyle(MoonPlaceTheme.accentBlue)
                .frame(width: 28, alignment: .leading)
            
            Text(option.nombre)
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity, alignment: .leading)
            
            Button {
                let impact = UIImpactFeedbackGenerator(style: isApplied ? .soft : .medium)
                impact.impactOccurred()
                onToggle(option)
            } label: {
                if workingOptionID == option.id {
                    ProgressView().tint(.white)
                } else {
                    ZStack(alignment: isApplied ? .trailing : .leading) {
                        Capsule()
                            .fill(isApplied ? MoonPlaceTheme.accentBlue : MoonPlaceTheme.surfaceSecondary)
                            .frame(width: 50, height: 30)
                        Circle()
                            .fill(Color.white)
                            .frame(width: 26, height: 26)
                            .padding(2)
                    }
                }
            }
            .disabled(isBusy || workingOptionID != nil)
            .buttonStyle(.plain)
        }
        .padding(16)
        .background(MoonPlaceTheme.surface, in: RoundedRectangle(cornerRadius: 16))
        .overlay(RoundedRectangle(cornerRadius: 16).stroke(MoonPlaceTheme.border, lineWidth: 1))
        .onAppear { checkStatus() }
        .onChange(of: workingOptionID) { _ in checkStatus() }
        .onChange(of: items.count) { _ in checkStatus() }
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

    var body: some View {
        VStack(spacing: 18) {
            Image("CobaltLogo")
                .resizable()
                .scaledToFit()
                .frame(width: 90, height: 90)
                .clipShape(Circle())
                .moonGlow(MoonPlaceTheme.accentBlue, radius: 8)

            Text(option.nombre).font(.title2.bold())
            Text(item?.packageURL.lastPathComponent ?? "Package not loaded")
                .font(.caption)
                .multilineTextAlignment(.center)
                .foregroundStyle(.secondary)
            Text("Use the tile to apply the packaged patch or restore its original files.")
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

    var body: some View {
        HStack {
            Image(systemName: icon).foregroundStyle(MoonPlaceTheme.accentBlue)
            TextField(title, text: $text).foregroundStyle(.white).textInputAutocapitalization(.never).autocorrectionDisabled()
        }
        .padding(14)
        .background(MoonPlaceTheme.surface, in: RoundedRectangle(cornerRadius: 12))
        .overlay(RoundedRectangle(cornerRadius: 12).stroke(MoonPlaceTheme.border, lineWidth: 1))
    }
}

private struct MoonPlaceAccountBadge: View {
    @ObservedObject var auth: MoonPlaceAuthStore

    private var subscriptionStatus: (label: String, color: Color, isActive: Bool) {
        guard let expiresAt = auth.expiresAt else {
            return ("Sin expiración", AccentColorStore.shared.accentColor, true)
        }
        return expiresAt > Date()
            ? ("Suscripción activa", .green, true)
            : ("Suscripción vencida", .red, false)
    }

    private var daysRemaining: Int? {
        guard let expiresAt = auth.expiresAt, expiresAt > Date() else { return nil }
        return Calendar.current.dateComponents([.day], from: Date(), to: expiresAt).day
    }

    var body: some View {
        HStack(spacing: 16) {
            ZStack {
                Circle().fill(AccentColorStore.shared.accentColor.opacity(0.2)).frame(width: 50, height: 50)
                Image(systemName: "person.fill").font(.title2).foregroundStyle(AccentColorStore.shared.accentColor)
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text(auth.username.isEmpty ? "Usuario" : auth.username)
                    .font(.headline.bold())
                    .foregroundStyle(.white)
                Text("Licencia vinculada")
                    .font(.caption)
                    .foregroundStyle(.white.opacity(0.6))
            }
            
            Spacer()
            
            let status = subscriptionStatus
            HStack(spacing: 4) {
                Circle().fill(status.color).frame(width: 6, height: 6)
                Text(status.label)
                    .font(.caption2.weight(.bold))
                    .foregroundStyle(status.color)
            }
            .padding(.horizontal, 10)
            .padding(.vertical, 6)
            .background(status.color.opacity(0.1), in: Capsule())
            .overlay(Capsule().stroke(status.color.opacity(0.3), lineWidth: 1))
        }
        .padding()
        .background(MoonPlaceTheme.surface, in: RoundedRectangle(cornerRadius: 16))
        .overlay(RoundedRectangle(cornerRadius: 16).stroke(MoonPlaceTheme.border, lineWidth: 1))
        
        // Expiration date + days remaining
        if let expiresAt = auth.expiresAt {
            HStack {
                Image(systemName: "calendar")
                    .foregroundStyle(MoonPlaceTheme.accentBlue)
                VStack(alignment: .leading, spacing: 2) {
                    Text("Vence: " + formattedDate(expiresAt))
                        .font(.subheadline.weight(.medium))
                        .foregroundStyle(.white)
                    if let days = daysRemaining {
                        Text("Quedan \(days) día\(days == 1 ? "" : "s")")
                            .font(.caption)
                            .foregroundStyle(.white.opacity(0.7))
                    } else {
                        Text("Suscripción vencida")
                            .font(.caption)
                            .foregroundStyle(.red.opacity(0.8))
                    }
                }
                Spacer()
            }
            .padding()
            .background(MoonPlaceTheme.surface, in: RoundedRectangle(cornerRadius: 16))
            .overlay(RoundedRectangle(cornerRadius: 16).stroke(MoonPlaceTheme.border, lineWidth: 1))
        }
    }

    private func formattedDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "es_ES")
        formatter.dateFormat = "d MMM yyyy"
        return formatter.string(from: date)
    }
}


/// Compact user + expiry block shown at the bottom of the control panel.
private struct MoonPlaceControlPanelUserBadge: View {
    @ObservedObject var auth: MoonPlaceAuthStore

    private var daysRemaining: Int? {
        guard let expiresAt = auth.expiresAt, expiresAt > Date() else { return nil }
        return Calendar.current.dateComponents([.day], from: Date(), to: expiresAt).day
    }

    var body: some View {
        HStack(spacing: 14) {
            Image(systemName: "person.crop.circle.fill")
                .font(.title2)
                .foregroundStyle(MoonPlaceTheme.accentBlue)

            VStack(alignment: .leading, spacing: 2) {
                Text(auth.username.isEmpty ? "Usuario" : auth.username)
                    .font(.subheadline.weight(.bold))
                    .foregroundStyle(.white)
                if let expiresAt = auth.expiresAt {
                    let fmt = DateFormatter()
                    let _ = { fmt.locale = Locale(identifier: "es_ES"); fmt.dateFormat = "d MMM yyyy" }()
                    Text("Vence: \(fmt.string(from: expiresAt))")
                        .font(.caption)
                        .foregroundStyle(.white.opacity(0.7))
                }
            }

            Spacer()

            if let days = daysRemaining {
                VStack(spacing: 0) {
                    Text("\(days)")
                        .font(.system(size: 20, weight: .black, design: .rounded))
                        .foregroundStyle(MoonPlaceTheme.accentBlue)
                    Text(days == 1 ? "día" : "días")
                        .font(.system(size: 9, weight: .bold))
                        .foregroundStyle(.white.opacity(0.6))
                }
            } else if auth.expiresAt != nil {
                Text("Vencida")
                    .font(.caption.weight(.bold))
                    .foregroundStyle(.red)
            }
        }
        .padding(14)
        .background(Color.black.opacity(0.3), in: RoundedRectangle(cornerRadius: 14))
        .overlay(RoundedRectangle(cornerRadius: 14).stroke(MoonPlaceTheme.accentBlue.opacity(0.3), lineWidth: 1))
    }
}

private struct MoonPlacePrimaryButton: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.headline.weight(.black))
            .foregroundStyle(MoonPlaceTheme.textPrimary)
            .frame(maxWidth: .infinity)
            .padding(16)
            .background(MoonPlaceTheme.accentBlue, in: RoundedRectangle(cornerRadius: 14))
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
                        Text("COBALT V5.2 · Versión 5.2")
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

// MARK: - Preset accent colors for COBALT

struct CobaltColorPreset: Identifiable, Equatable {
    let id: String
    let name: String
    let hex: String
    var color: Color { Color(hex: hex) }
}

extension CobaltColorPreset {
    static let presets: [CobaltColorPreset] = [
        // Blues
        .init(id: "cobalt_blue",  name: "Cobalt",   hex: "#168BFF"),
        .init(id: "ice_blue",     name: "Ice",       hex: "#00C8FF"),
        .init(id: "navy",         name: "Navy",      hex: "#3D5AFE"),
        // Purples
        .init(id: "violet",       name: "Violet",    hex: "#A855F7"),
        .init(id: "neon_purple",  name: "Neon",      hex: "#D946EF"),
        .init(id: "lavender",     name: "Lavender",  hex: "#818CF8"),
        // Reds / Pinks
        .init(id: "crimson",      name: "Crimson",   hex: "#EF4444"),
        .init(id: "rose",         name: "Rose",      hex: "#FB7185"),
        .init(id: "hot_pink",     name: "Pink",      hex: "#FF0099"),
        // Oranges / Yellows
        .init(id: "orange",       name: "Orange",    hex: "#F97316"),
        .init(id: "amber",        name: "Amber",     hex: "#F59E0B"),
        .init(id: "gold",         name: "Gold",      hex: "#EAB308"),
        // Greens / Cyans
        .init(id: "emerald",      name: "Emerald",   hex: "#10B981"),
        .init(id: "lime",         name: "Lime",      hex: "#84CC16"),
        .init(id: "cyan",         name: "Cyan",      hex: "#06B6D4"),
        // Neutrals
        .init(id: "silver",       name: "Silver",    hex: "#94A3B8"),
        .init(id: "white",        name: "White",     hex: "#F1F5F9"),
    ]
}

// MARK: - Accent Color Manager

extension CobaltColorPreset {
    static let bgPresets: [CobaltColorPreset] = [
        // Clsicos
        .init(id: "bg_dark", name: "Classic", hex: "#08090B"),
        .init(id: "bg_onyx", name: "Onyx", hex: "#141518"),
        .init(id: "bg_charcoal", name: "Charcoal", hex: "#1C1E24"),
        // Azules / Navy
        .init(id: "bg_midnight", name: "Midnight", hex: "#0B0F19"),
        .init(id: "bg_navy", name: "Dark Navy", hex: "#050B14"),
        .init(id: "bg_ocean", name: "Abyss", hex: "#04101A"),
        .init(id: "bg_indigo", name: "Deep Indigo", hex: "#0A0B1E"),
        // Morados / Prpuras
        .init(id: "bg_deep_purple", name: "Deep Purple", hex: "#11091A"),
        .init(id: "bg_plum", name: "Plum", hex: "#1E0F1E"),
        // Verdes
        .init(id: "bg_emerald", name: "Dark Emerald", hex: "#06140D"),
        .init(id: "bg_forest", name: "Forest", hex: "#09170E"),
        // Rojos / Naranjas
        .init(id: "bg_crimson", name: "Dark Blood", hex: "#1A0808"),
        .init(id: "bg_maroon", name: "Maroon", hex: "#1E0B0B"),
        .init(id: "bg_chocolate", name: "Cocoa", hex: "#170D08"),
        // Extra
        .init(id: "bg_gold_dark", name: "Dark Gold", hex: "#1A150A")
    ]
}

final class AccentColorStore: ObservableObject {
    static let shared = AccentColorStore()

    private let storageKey = "cobalt.accent.color.preset.id"
    private let bgStorageKey = "cobalt.bg.color.preset.id"

    @Published private(set) var current: CobaltColorPreset
    @Published private(set) var currentBg: CobaltColorPreset

    private init() {
        let savedID = UserDefaults.standard.string(forKey: "cobalt.accent.color.preset.id") ?? "cobalt_blue"
        current = CobaltColorPreset.presets.first { $0.id == savedID } ?? CobaltColorPreset.presets[0]

        let savedBgID = UserDefaults.standard.string(forKey: "cobalt.bg.color.preset.id") ?? "bg_dark"
        currentBg = CobaltColorPreset.bgPresets.first { $0.id == savedBgID } ?? CobaltColorPreset.bgPresets[0]
    }

    func select(_ preset: CobaltColorPreset) {
        current = preset
        UserDefaults.standard.set(preset.id, forKey: storageKey)
    }

    func selectBg(_ preset: CobaltColorPreset) {
        currentBg = preset
        UserDefaults.standard.set(preset.id, forKey: bgStorageKey)
    }

    var accentColor: Color { current.color }
    var bgColor: Color { currentBg.color }
}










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
                    Text("COBALT V5.2")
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
