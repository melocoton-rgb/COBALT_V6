import SwiftUI

public struct TermsView: View {
    @ObservedObject var store: TermsStore
    var isReviewMode: Bool = false
    var onBack: (() -> Void)? = nil
    var onAccepted: (() -> Void)? = nil
    
    @State private var hasReadAndAccepted: Bool = false
    @State private var showRejectionAlert: Bool = false
    @Environment(\.dismiss) private var dismiss
    
    public init(
        store: TermsStore,
        isReviewMode: Bool = false,
        onBack: (() -> Void)? = nil,
        onAccepted: (() -> Void)? = nil
    ) {
        self.store = store
        self.isReviewMode = isReviewMode
        self.onBack = onBack
        self.onAccepted = onAccepted
    }
    
    public var body: some View {
        ZStack {
            // Fondo nocturno profundo característico de COBALT V6
            Color(red: 0.03, green: 0.035, blue: 0.05)
                .ignoresSafeArea()

            // Iluminación ambiental sutil
            RadialGradient(
                colors: [AccentColorStore.shared.accentGlow.opacity(0.18), Color.clear],
                center: .top,
                startRadius: 0,
                endRadius: 460
            )
            .ignoresSafeArea()
            
            VStack(spacing: 0) {
                // Barra de navegación superior
                topBar
                    .padding(.horizontal, 20)
                    .padding(.top, 14)
                    .padding(.bottom, 6)

                ScrollView(.vertical, showsIndicators: false) {
                    VStack(spacing: 22) {
                        // Header con Logo y Título
                        headerView
                            .padding(.top, 10)

                        // Secciones de Términos
                        termsCardsView

                        // Espacio al fondo para no tapar con los controles
                        Spacer().frame(height: 12)
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 24)
                }

                // Área inferior de Aceptación y Controles (oculta en modo revisión)
                if !isReviewMode {
                    bottomActionArea
                }
            }
        }
        .alert("Atención", isPresented: $showRejectionAlert) {
            Button("Entendido", role: .cancel) { }
        } message: {
            Text("Para continuar a COBALT V6 debes aceptar las condiciones. Puedes volver a revisarlas cuando quieras en Configuración.")
        }
        .interactiveDismissDisabled(!isReviewMode)
    }

    // MARK: - Subviews

    private var topBar: some View {
        HStack {
            if let onBack = onBack {
                Button(action: onBack) {
                    HStack(spacing: 6) {
                        Image(systemName: "chevron.left")
                            .font(.system(size: 14, weight: .bold))
                        Text("Volver")
                            .font(.system(size: 14, weight: .semibold, design: .rounded))
                    }
                    .foregroundStyle(.white.opacity(0.85))
                    .padding(.horizontal, 14)
                    .padding(.vertical, 8)
                    .background(Color.white.opacity(0.08), in: Capsule())
                    .overlay(Capsule().stroke(Color.white.opacity(0.12), lineWidth: 1))
                }
            } else {
                Spacer().frame(width: 20)
            }

            Spacer()

            if isReviewMode {
                Button("Listo") {
                    dismiss()
                }
                .font(.system(size: 15, weight: .bold, design: .rounded))
                .foregroundStyle(AccentColorStore.shared.accentColor)
                .padding(.horizontal, 14)
                .padding(.vertical, 6)
                .background(AccentColorStore.shared.accentColor.opacity(0.15), in: Capsule())
            }
        }
    }

    private var headerView: some View {
        VStack(spacing: 14) {
            Image("CobaltLogo")
                .resizable()
                .scaledToFit()
                .frame(width: 76, height: 76)
                .clipShape(Circle())
                .shadow(color: AccentColorStore.shared.accentGlow.opacity(0.55), radius: 14, x: 0, y: 0)

            VStack(spacing: 6) {
                Text("Términos y Condiciones")
                    .font(.system(size: 26, weight: .black, design: .rounded))
                    .foregroundStyle(.white)
                    .multilineTextAlignment(.center)

                Text("Lee atentamente esta información antes de continuar a COBALT V6.")
                    .font(.system(size: 13, weight: .medium, design: .rounded))
                    .foregroundStyle(.white.opacity(0.68))
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 12)
            }
        }
    }

    private var termsCardsView: some View {
        VStack(spacing: 16) {
            termCard(
                icon: "shield.checkerboard",
                iconColor: AccentColorStore.shared.accentColor,
                title: "Uso responsable",
                bodyText: "COBALT está diseñado para ofrecer una experiencia cuidada, sencilla y profesional. Al aceptar, te comprometes a usarlo bajo tu responsabilidad, sin abusos y respetando las normas del juego. Enyell Tools y Alex Lands no garantizan ausencia de baneos o restricciones, incluso siguiendo las recomendaciones de uso."
            )

            termCard(
                icon: "lock.shield.fill",
                iconColor: Color(red: 0.35, green: 0.65, blue: 1.0),
                title: "Seguridad y Licencia",
                bodyText: "La licencia vinculada a tu cuenta es personal e intransferible. La aplicación verifica la autenticidad de la sesión y la integridad de los paquetes en segundo plano mediante protocolos seguros."
            )

            termCard(
                icon: "checkmark.seal.fill",
                iconColor: Color(red: 0.3, green: 0.85, blue: 0.5),
                title: "Aceptación de Riesgos",
                bodyText: "Al marcar la casilla y pulsar 'Aceptar y continuar', confirmas que has leído estas condiciones, comprendes los riesgos descritos y aceptas continuar con la ejecución de COBALT V6."
            )
        }
    }

    private func termCard(icon: String, iconColor: Color, title: String, bodyText: String) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 10) {
                ZStack {
                    RoundedRectangle(cornerRadius: 10, style: .continuous)
                        .fill(iconColor.opacity(0.14))
                        .frame(width: 32, height: 32)
                        .overlay(
                            RoundedRectangle(cornerRadius: 10, style: .continuous)
                                .stroke(iconColor.opacity(0.35), lineWidth: 1)
                        )
                    Image(systemName: icon)
                        .font(.system(size: 14, weight: .bold))
                        .foregroundStyle(iconColor)
                }

                Text(title)
                    .font(.system(size: 16, weight: .bold, design: .rounded))
                    .foregroundStyle(.white)
            }

            Text(bodyText)
                .font(.system(size: 13, weight: .regular))
                .foregroundStyle(.white.opacity(0.82))
                .lineSpacing(3)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            Color(red: 0.07, green: 0.08, blue: 0.11).opacity(0.88),
            in: RoundedRectangle(cornerRadius: 16, style: .continuous)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .stroke(Color.white.opacity(0.08), lineWidth: 1)
        )
    }

    private var bottomActionArea: some View {
        VStack(spacing: 16) {
            Divider()
                .background(Color.white.opacity(0.1))

            // Casilla de verificación
            Button(action: {
                withAnimation(.easeInOut(duration: 0.18)) {
                    hasReadAndAccepted.toggle()
                }
            }) {
                HStack(alignment: .center, spacing: 12) {
                    ZStack {
                        RoundedRectangle(cornerRadius: 6, style: .continuous)
                            .fill(hasReadAndAccepted ? AccentColorStore.shared.accentColor : Color.white.opacity(0.08))
                            .frame(width: 24, height: 24)
                            .overlay(
                                RoundedRectangle(cornerRadius: 6, style: .continuous)
                                    .stroke(hasReadAndAccepted ? AccentColorStore.shared.accentColor : Color.white.opacity(0.3), lineWidth: 1.5)
                            )
                        if hasReadAndAccepted {
                            Image(systemName: "checkmark")
                                .font(.system(size: 13, weight: .bold))
                                .foregroundStyle(.white)
                        }
                    }

                    Text("He leído y acepto las condiciones de uso y comprendo los riesgos indicados.")
                        .font(.system(size: 13, weight: .medium, design: .rounded))
                        .foregroundStyle(.white.opacity(0.9))
                        .multilineTextAlignment(.leading)
                        .fixedSize(horizontal: false, vertical: true)

                    Spacer(minLength: 0)
                }
            }
            .buttonStyle(.plain)
            .padding(.horizontal, 22)

            // Botón de Aceptar y Continuar
            VStack(spacing: 10) {
                Button(action: {
                    store.acceptTerms()
                    onAccepted?()
                }) {
                    HStack(spacing: 8) {
                        Text("Aceptar y continuar")
                            .font(.system(size: 16, weight: .bold, design: .rounded))
                        Image(systemName: "arrow.right")
                            .font(.system(size: 14, weight: .bold))
                    }
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .background(
                        hasReadAndAccepted
                            ? AnyView(AccentColorStore.shared.activeTabGradient)
                            : AnyView(Color.white.opacity(0.12))
                    )
                    .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                    .overlay(
                        RoundedRectangle(cornerRadius: 14, style: .continuous)
                            .stroke(hasReadAndAccepted ? AccentColorStore.shared.accentColor.opacity(0.6) : Color.clear, lineWidth: 1)
                    )
                    .shadow(
                        color: hasReadAndAccepted ? AccentColorStore.shared.accentGlow.opacity(0.4) : Color.clear,
                        radius: 12,
                        y: 4
                    )
                }
                .disabled(!hasReadAndAccepted)

                Button(action: {
                    showRejectionAlert = true
                }) {
                    Text("No acepto")
                        .font(.system(size: 14, weight: .semibold, design: .rounded))
                        .foregroundStyle(.white.opacity(0.45))
                        .padding(.vertical, 6)
                }
            }
            .padding(.horizontal, 22)
            .padding(.bottom, 22)
        }
        .background(
            Color(red: 0.05, green: 0.055, blue: 0.08)
                .ignoresSafeArea(edges: .bottom)
        )
    }
}
