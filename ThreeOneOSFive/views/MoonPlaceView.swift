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
    case aimbot = "Aimbot"
    case hologramas = "Hologramas"
    case esp = "ESP"
    case hologramaPersonaje = "Holograma PJ"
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
        return item.packageURL.lastPathComponent.caseInsensitiveCompare(archivo) == .orderedSame
    }
}

private enum MoonPlaceCatalog {
    static let patches: [MoonPlacePatchConfig] = [
        // FREE FIRE TH
        .init(id: "v1f-aimbot-cabeza", nombre: "Aimbot cabeza (Antena)", categoria: .aimbot, archivo: "AIMBOT CABEZA - ANTENA FFTH.3105", icon: "scope", mode: .v1f),
        .init(id: "v1f-aimbot-cabeza-sa", nombre: "Aimbot cabeza (Sin Antena)", categoria: .aimbot, archivo: "AIMBOT CABEZA SIN ANTENA FFTH.3105", icon: "scope", mode: .v1f),
        
        .init(id: "v1f-aimbot-cuello", nombre: "Aimbot cuello (Antena)", categoria: .aimbot, archivo: "AIMBOT CUELLO - ANTENA FFTH.3105", icon: "scope", mode: .v1f),
        .init(id: "v1f-aimbot-cuello-sa", nombre: "Aimbot cuello (Sin Antena)", categoria: .aimbot, archivo: "AIMBOT CUELLO SN ANTENA FFTH.3105", icon: "scope", mode: .v1f),
        
        .init(id: "v1f-aimbot-drag", nombre: "Aimbot drag (Antena)", categoria: .aimbot, archivo: "AIMBOT DRAG - ANTENA FFTH.3105", icon: "scope", mode: .v1f),
        .init(id: "v1f-aimbot-drag-sa", nombre: "Aimbot drag (Sin Antena)", categoria: .aimbot, archivo: "AIMBOT DRAG SIN ANTENA FFTH.3105", icon: "scope", mode: .v1f),
        
        .init(id: "v1f-aimbot-pecho", nombre: "Aimbot pecho (Antena)", categoria: .aimbot, archivo: "AIMBOT PECHO - ANTENA FFTH.3105", icon: "scope", mode: .v1f),
        .init(id: "v1f-aimbot-pecho-sa", nombre: "Aimbot pecho (Sin Antena)", categoria: .aimbot, archivo: "AIMBOT PECHO SN ANTENA  FFTH.3105", icon: "scope", mode: .v1f),
        
        .init(id: "v1f-holo-armas-bordes", nombre: "Holo armas (Bordes)", categoria: .hologramas, archivo: "HOLOGRAMA ARMAS BORDES FFTH.3105", icon: "eye.circle.fill", mode: .v1f),
        .init(id: "v1f-holo-armas-rgb", nombre: "Holo armas (RGB)", categoria: .hologramas, archivo: "HOLOGRAMA ARMAS RGB FFTH.3105", icon: "eye.circle.fill", mode: .v1f),
        .init(id: "v1f-holo-armas-robotico", nombre: "Holo armas (Robótico Black)", categoria: .hologramas, archivo: "HOLO ARMAS ROBÓTICO BLACK FFTH.3105", icon: "eye.circle.fill", mode: .v1f),
        
        .init(id: "v1f-esp-lineas", nombre: "ESP Linea", categoria: .esp, archivo: "ANTENA ESP LINEAS FFTH.3105", icon: "antenna.radiowaves.left.and.right", mode: .v1f),
        
        .init(id: "v1f-holo-pj", nombre: "Holograma PJ", categoria: .hologramaPersonaje, archivo: "HOLOGRAMA PERSONAJE FFTH.3105", icon: "person.crop.circle.fill", mode: .v1f),
        .init(id: "v1f-holo-pj2", nombre: "Holograma PJ 2", categoria: .hologramaPersonaje, archivo: "HOLOGRAMA PERSONAJE2 FFTH.3105", icon: "person.crop.circle.fill", mode: .v1f),
        
        // FREE FIRE MAX
        .init(id: "v2fx-aimbot-cabeza", nombre: "Aimbot cabeza (Antena)", categoria: .aimbot, archivo: "AIMBOT CABEZA - ANTENA FFMAX.3105", icon: "scope", mode: .v2fx),
        .init(id: "v2fx-aimbot-cabeza-sa", nombre: "Aimbot cabeza (Sin Antena)", categoria: .aimbot, archivo: "AIMBOT CABEZA SIN ANTENA FFMAX.3105", icon: "scope", mode: .v2fx),
        
        .init(id: "v2fx-aimbot-cuello", nombre: "Aimbot cuello (Antena)", categoria: .aimbot, archivo: "AIMBOT CUELLO - ANTENA FFMAX.3105", icon: "scope", mode: .v2fx),
        .init(id: "v2fx-aimbot-cuello-sa", nombre: "Aimbot cuello (Sin Antena)", categoria: .aimbot, archivo: "AIMBOT CUELLO SN ANTENA FFMAX.3105", icon: "scope", mode: .v2fx),
        
        .init(id: "v2fx-aimbot-drag", nombre: "Aimbot drag (Antena)", categoria: .aimbot, archivo: "AIMBOT DRAG - ANTENA FFMAX.3105", icon: "scope", mode: .v2fx),
        .init(id: "v2fx-aimbot-drag-sa", nombre: "Aimbot drag (Sin Antena)", categoria: .aimbot, archivo: "AIMBOT DRAG SIN ANTENA FFMAX.3105", icon: "scope", mode: .v2fx),
        
        .init(id: "v2fx-aimbot-pecho", nombre: "Aimbot pecho (Antena)", categoria: .aimbot, archivo: "AIMBOT PECHO - ANTENA FFMAX.3105", icon: "scope", mode: .v2fx),
        
        .init(id: "v2fx-holo-armas-bordes", nombre: "Holo armas (Bordes)", categoria: .hologramas, archivo: "HOLO ARMAS BORDES FFMAX.3105", icon: "eye.circle.fill", mode: .v2fx),
        .init(id: "v2fx-holo-armas-bordes-nuevo", nombre: "Holo armas (Bordes Nuevo)", categoria: .hologramas, archivo: "HOLOGRAMA ARMAS BORDES FFMAX.3105", icon: "eye.circle.fill", mode: .v2fx),
        
        .init(id: "v2fx-holo-pj", nombre: "Holograma PJ", categoria: .hologramaPersonaje, archivo: "HOLOGRAMA  PERSONAJES FFMAX.3105", icon: "person.crop.circle.fill", mode: .v2fx)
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
                apply(result)
                updateOnlineStatus(isOnline: true)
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
        username = result.username
        phone = result.phone
        expiresAt = result.expiresAt
        isAuthenticated = true
        isWorking = false
        errorMessage = nil
    }

    func logout() {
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
            let formatter = ISO8601DateFormatter()
            formatter.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
            if let expDate = formatter.date(from: expStr) ?? ISO8601DateFormatter().date(from: expStr),
               expDate < Date() {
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
}

public struct MoonPlaceView: View {
    @EnvironmentObject private var patchStore: PatchProjectStore
    @Environment(\.scenePhase) private var scenePhase
    @StateObject private var auth = MoonPlaceAuthStore()
    @State private var selectedMode: MoonPlaceMode?
    
    @State private var selectedOption: MoonPlacePatchConfig?
    @State private var workingOptionID: String?
    @State private var message: String?
    
    // Heartbeat timer (5 minutos = 300 segundos)
    let heartbeatTimer = Timer.publish(every: 300, on: .main, in: .common).autoconnect()

    public init() {}

    public var body: some View {
        ZStack {
            MoonPlaceBackground()
            if !auth.isAuthenticated {
                MoonPlaceLoginView(auth: auth)
                    .transition(.opacity.combined(with: .move(edge: .bottom)))
            } else if !MoonKeyValidator.verifySecuritySeal() {
                // TRAMPA VISUAL: Si forzaron el login pero no hay sello, no dibujamos la UI y provocamos un Crash
                Color.clear.onAppear { fatalError() }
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
                    onToggle: toggle
                )
                .transition(.opacity.combined(with: .move(edge: .trailing)))
            }
        }
        .animation(.easeInOut(duration: 0.35), value: auth.isAuthenticated)
        .animation(.easeInOut(duration: 0.35), value: selectedMode)
        .sheet(item: $selectedOption) { option in
            MoonPlacePatchInfoView(option: option, item: matchingItem(for: option))
        }
        .alert("COBALT", isPresented: Binding(get: { message != nil }, set: { if !$0 { message = nil } })) {
            Button("OK") { message = nil }
        } message: {
            Text(message ?? "")
        }
        .onChange(of: scenePhase) { newPhase in
            if auth.isAuthenticated {
                if newPhase == .active {
                    auth.updateOnlineStatus(isOnline: true)
                }
                // Se mantiene online al minimizar (.background)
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
            }
        }
        .onDisappear {
            // Se mantiene online al desaparecer vistas internas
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
            fatalError()
        }
        
        // TRAMPA 2: Nombre de la app original
        let displayName = (Bundle.main.infoDictionary?["CFBundleDisplayName"] as? String) ?? (Bundle.main.infoDictionary?["CFBundleName"] as? String) ?? ""
        let validNames = ["COBALT", "COBALT V4", "COBALT V4.1"]
        guard validNames.contains(displayName) else {
            fatalError()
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
                
                if let receipt = DevicePatchService.latestReceipt(projectID: project.id) {
                    try DevicePatchService.restore(receipt: receipt)
                } else {
                    let source = item.summary.schemaVersion >= 2 && item.canInspectContents
                        ? try PatchProjectLibrary.synchronizeWorkspace(item: item)
                        : project
                    _ = try DevicePatchService.apply(project: source)
                }
                await MainActor.run {
                    patchStore.reload()
                    workingOptionID = nil
                }
            } catch let error as MoonKeyValidator.KeyError {
                await MainActor.run {
                    workingOptionID = nil
                    message = error.errorDescription
                    if error == .banned || error == .expired || error == .maintenance {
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
        ZStack {
            MoonPlaceTheme.background
                .ignoresSafeArea()
        }
    }
}

private struct MoonPlaceLoginView: View {
    @ObservedObject var auth: MoonPlaceAuthStore

    @State private var key = ""
    @AppStorage("savedLicenseKey") private var savedLicenseKey = ""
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
                Text("COBALT V4.1 · Versión 4.1")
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
                    // Dummy spacer to balance HStack since we removed settings button
                    Color.clear.frame(width: 44, height: 44)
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
                    let visibleOptions = MoonPlaceCatalog.patches.filter { $0.mode == mode && $0.categoria == activeTab }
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
    
    var body: some View {
        let item = items.first(where: option.matches)
        let isApplied = item != nil && DevicePatchService.latestReceipt(projectID: item!.id) != nil
        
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
            return ("Sin expiración", .blue, true)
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
                Circle().fill(Color.blue.opacity(0.2)).frame(width: 50, height: 50)
                Image(systemName: "person.fill").font(.title2).foregroundStyle(.blue)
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
            RadialGradient(colors: [Color.blue.opacity(0.25), Color.clear], center: .topLeading, startRadius: 0, endRadius: 250).ignoresSafeArea()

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
                        Text("COBALT V4.1 · Versión 4.1")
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
