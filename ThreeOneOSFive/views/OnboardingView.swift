import SwiftUI

private enum OnboardingStage {
    case welcome
    case terms
}

struct OnboardingView: View {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @AppStorage(AppLanguage.storageKey) private var languageCode = AppLanguage.defaultLanguage.rawValue
    
    @State private var stage: OnboardingStage = .welcome
    @StateObject private var termsStore = TermsStore()
    
    var onComplete: () -> Void

    private var language: AppLanguage {
        AppLanguage(rawValue: languageCode) ?? .english
    }

    private var motionAnimation: Animation? {
        reduceMotion ? nil : .easeInOut(duration: 0.28)
    }

    private var compatibility: ExploitSupportPolicy.SystemCompatibilityResult {
        ExploitSupportPolicy.evaluateDeviceCompatibility()
    }

    var body: some View {
        ZStack {
            switch stage {
            case .welcome:
                welcomeScreen
                    .transition(
                        reduceMotion
                            ? .opacity
                            : .asymmetric(
                                insertion: .move(edge: .leading).combined(with: .opacity),
                                removal: .move(edge: .leading).combined(with: .opacity)
                            )
                    )
            case .terms:
                TermsView(
                    store: termsStore,
                    isReviewMode: false,
                    onBack: {
                        withAnimation(motionAnimation) {
                            stage = .welcome
                        }
                    },
                    onAccepted: {
                        OnboardingStore.markCompleted()
                        onComplete()
                    }
                )
                .transition(
                    reduceMotion
                        ? .opacity
                        : .asymmetric(
                            insertion: .move(edge: .trailing).combined(with: .opacity),
                            removal: .move(edge: .trailing).combined(with: .opacity)
                        )
                )
            }
        }
    }

    // MARK: - Screen 1: Welcome to COBALT (Identidad Azul Original + Detección iOS)

    private var welcomeScreen: some View {
        ZStack {
            // Fondo azul oscuro original
            LinearGradient(
                colors: [Color(red: 0.02, green: 0.05, blue: 0.12), Color(red: 0.01, green: 0.02, blue: 0.06)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            // Iluminación y resplandor ambiental azul
            RadialGradient(
                colors: [Color.blue.opacity(0.24), Color.clear],
                center: .top,
                startRadius: 0,
                endRadius: 380
            )
            .ignoresSafeArea()

            VStack(spacing: 0) {
                ScrollView(.vertical, showsIndicators: false) {
                    VStack(spacing: 24) {
                        Spacer().frame(height: 16)

                        // Logotipo EA / Cobalt Original
                        Image("CobaltLogo")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 110, height: 110)
                            .clipShape(Circle())
                            .shadow(color: Color.blue.opacity(0.7), radius: 18, x: 0, y: 0)

                        // Título y Subtítulo originales
                        VStack(spacing: 8) {
                            Text(language.text("onboarding.welcome_title"))
                                .font(.system(size: 28, weight: .black, design: .rounded))
                                .foregroundStyle(.white)
                                .multilineTextAlignment(.center)

                            Text(language.text("onboarding.welcome_message"))
                                .font(.system(size: 14, weight: .semibold, design: .rounded))
                                .foregroundStyle(.white.opacity(0.75))
                                .multilineTextAlignment(.center)
                                .tracking(1)
                        }

                        // Badge de identidad oficial
                        HStack(spacing: 8) {
                            Image(systemName: "checkmark.seal.fill")
                                .foregroundStyle(Color(red: 0.2, green: 0.6, blue: 1.0))
                            Text(language.text("onboarding.welcome_badge"))
                                .font(.footnote.weight(.semibold))
                                .foregroundStyle(Color(red: 0.2, green: 0.6, blue: 1.0))
                        }
                        .padding(.horizontal, 18)
                        .padding(.vertical, 9)
                        .background(Color.blue.opacity(0.12), in: Capsule())
                        .overlay(Capsule().stroke(Color.blue.opacity(0.4), lineWidth: 1))

                        // Card: Detección Automática de Compatibilidad con iOS
                        iosCompatibilityCard

                        Spacer().frame(height: 16)
                    }
                    .padding(.horizontal, 22)
                    .padding(.bottom, 24)
                }

                // Botón inferior para continuar al paso 2 (Términos)
                welcomeBottomBar
            }
        }
    }

    // MARK: - Tarjeta de Detección de Compatibilidad iOS

    private var iosCompatibilityCard: some View {
        VStack(alignment: .leading, spacing: 14) {
            // Cabecera de la tarjeta
            HStack(spacing: 10) {
                ZStack {
                    RoundedRectangle(cornerRadius: 10, style: .continuous)
                        .fill(Color.blue.opacity(0.2))
                        .frame(width: 34, height: 34)
                        .overlay(
                            RoundedRectangle(cornerRadius: 10, style: .continuous)
                                .stroke(Color.blue.opacity(0.4), lineWidth: 1)
                        )
                    Image(systemName: "iphone.gen2")
                        .font(.system(size: 15, weight: .bold))
                        .foregroundStyle(Color(red: 0.35, green: 0.7, blue: 1.0))
                }

                Text("Compatibilidad del Sistema")
                    .font(.system(size: 16, weight: .bold, design: .rounded))
                    .foregroundStyle(.white)

                Spacer()

                // Indicador visual verde (compatible) o rojo (no compatible)
                statusPill
            }

            Divider()
                .background(Color.blue.opacity(0.25))

            // Información detallada de versión y hardware
            VStack(spacing: 9) {
                infoRow(
                    label: "Dispositivo detectado",
                    value: "\(AppInfo.hardwareDisplayName) (\(compatibility.build))"
                )

                infoRow(
                    label: "Versión de iOS",
                    value: compatibility.formattedVersion,
                    highlightColor: compatibility.isCompatible ? .green : .red
                )

                infoRow(
                    label: "Versión máxima admitida",
                    value: compatibility.maximumSupported,
                    highlightColor: Color(red: 0.4, green: 0.75, blue: 1.0)
                )
            }

            Divider()
                .background(Color.blue.opacity(0.25))

            // Mensaje de estado dinámico
            HStack(alignment: .top, spacing: 8) {
                Image(systemName: compatibility.isCompatible ? "checkmark.circle.fill" : (compatibility.isVerifiable ? "xmark.octagon.fill" : "exclamationmark.triangle.fill"))
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundStyle(compatibility.isCompatible ? Color.green : (compatibility.isVerifiable ? Color.red : Color.orange))
                    .padding(.top, 1)

                VStack(alignment: .leading, spacing: 3) {
                    Text(compatibility.statusMessage)
                        .font(.system(size: 12, weight: .semibold, design: .rounded))
                        .foregroundStyle(compatibility.isCompatible ? Color.green.opacity(0.95) : (compatibility.isVerifiable ? Color.red.opacity(0.95) : Color.orange))

                    Text("Rangos admitidos: iOS 17.0–17.7.x · 18.0–18.7.1 · 26.0–26.6.1")
                        .font(.system(size: 11, weight: .regular))
                        .foregroundStyle(.white.opacity(0.55))
                }
            }
        }
        .padding(18)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            Color(red: 0.04, green: 0.08, blue: 0.18).opacity(0.85),
            in: RoundedRectangle(cornerRadius: 18, style: .continuous)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .stroke(
                    compatibility.isCompatible
                        ? Color.blue.opacity(0.4)
                        : Color.red.opacity(0.45),
                    lineWidth: 1
                )
        )
    }

    private var statusPill: some View {
        HStack(spacing: 5) {
            Circle()
                .fill(compatibility.isCompatible ? Color.green : (compatibility.isVerifiable ? Color.red : Color.orange))
                .frame(width: 8, height: 8)
                .shadow(
                    color: compatibility.isCompatible ? Color.green.opacity(0.8) : Color.red.opacity(0.8),
                    radius: 4
                )

            Text(compatibility.statusTitle)
                .font(.system(size: 12, weight: .bold, design: .rounded))
                .foregroundStyle(compatibility.isCompatible ? Color.green : (compatibility.isVerifiable ? Color.red : Color.orange))
        }
        .padding(.horizontal, 10)
        .padding(.vertical, 5)
        .background(
            (compatibility.isCompatible ? Color.green : (compatibility.isVerifiable ? Color.red : Color.orange))
                .opacity(0.14),
            in: Capsule()
        )
        .overlay(
            Capsule()
                .stroke(
                    (compatibility.isCompatible ? Color.green : (compatibility.isVerifiable ? Color.red : Color.orange))
                        .opacity(0.45),
                    lineWidth: 1
                )
        )
    }

    private func infoRow(label: String, value: String, highlightColor: Color? = nil) -> some View {
        HStack {
            Text(label)
                .font(.system(size: 12, weight: .medium))
                .foregroundStyle(.white.opacity(0.65))

            Spacer()

            Text(value)
                .font(.system(size: 12, weight: .semibold, design: .monospaced))
                .foregroundStyle(highlightColor ?? .white.opacity(0.9))
        }
    }

    private var welcomeBottomBar: some View {
        VStack(spacing: 0) {
            Divider()
                .background(Color.blue.opacity(0.2))

            Button(action: {
                withAnimation(motionAnimation) {
                    stage = .terms
                }
            }) {
                HStack(spacing: 8) {
                    Text("Continuar")
                        .font(.system(size: 16, weight: .bold, design: .rounded))
                    Image(systemName: "arrow.right")
                        .font(.system(size: 14, weight: .bold))
                }
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 16)
                .background(
                    LinearGradient(
                        colors: [Color(red: 0.15, green: 0.45, blue: 0.95), Color(red: 0.08, green: 0.3, blue: 0.8)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                .overlay(
                    RoundedRectangle(cornerRadius: 14, style: .continuous)
                        .stroke(Color.blue.opacity(0.5), lineWidth: 1)
                )
                .shadow(color: Color.blue.opacity(0.4), radius: 12, y: 4)
            }
            .buttonStyle(.plain)
            .padding(.horizontal, 22)
            .padding(.top, 14)
            .padding(.bottom, 24)
        }
        .background(
            Color(red: 0.015, green: 0.03, blue: 0.08)
                .ignoresSafeArea(edges: .bottom)
        )
    }
}

// MARK: - Onboarding Persistence & State Management

enum OnboardingStore {
    static let completedVersionKey = "onboarding.completedVersion"
    static let completedWelcomeKey = "cobalt.onboarding.welcome.completed"

    static var currentVersion: String {
        let v = Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? "6.0"
        let b = Bundle.main.object(forInfoDictionaryKey: "CFBundleVersion") as? String ?? "1"
        return "\(v) (\(b))"
    }

    static func shouldShow() -> Bool {
#if targetEnvironment(simulator)
        if ProcessInfo.processInfo.arguments.contains("--skip-onboarding") { return false }
        if ProcessInfo.processInfo.arguments.contains("--reset-onboarding") { return true }
#endif
        // Si el usuario aún no completó la bienvenida, mostrar flujo inicial
        let welcomeCompleted = UserDefaults.standard.bool(forKey: completedWelcomeKey)
        if !welcomeCompleted {
            return true
        }

        // Si ya completó la bienvenida, comprobar si aceptó los términos actuales
        let acceptedTermsVersion = UserDefaults.standard.integer(forKey: "cobalt_accepted_terms_version")
        if acceptedTermsVersion < TermsStore.currentTermsVersion {
            return true
        }

        return false
    }

    static func markCompleted() {
        UserDefaults.standard.set(true, forKey: completedWelcomeKey)
        UserDefaults.standard.set(currentVersion, forKey: completedVersionKey)
    }
}
