import SwiftUI
import Combine

// MARK: - Color Hex Extension
extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: // RGB (12-bit)
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: // RGB (24-bit)
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: // ARGB (32-bit)
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (255, 0, 0, 0)
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue:  Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}

// MARK: - Color Preset Model
struct CobaltColorPreset: Identifiable, Equatable {
    let id: String
    let name: String
    let hex: String
    let lightHex: String
    let darkHex: String

    var color: Color { Color(hex: hex) }
    var lightColor: Color { Color(hex: lightHex) }
    var darkColor: Color { Color(hex: darkHex) }

    init(id: String, name: String, hex: String, lightHex: String? = nil, darkHex: String? = nil) {
        self.id = id
        self.name = name
        self.hex = hex
        self.lightHex = lightHex ?? hex
        self.darkHex = darkHex ?? hex
    }
}

extension CobaltColorPreset {
    static let presets: [CobaltColorPreset] = [
        // Luxury Gold (Default Identity)
        .init(id: "gold",         name: "Gold",        hex: "#F5C242", lightHex: "#FFF4B8", darkHex: "#9E6E1A"),
        // Blues & Cyans
        .init(id: "cobalt_blue",  name: "Cobalt",      hex: "#168BFF", lightHex: "#93C5FD", darkHex: "#1E40AF"),
        .init(id: "cyan",         name: "Cyan",        hex: "#06B6D4", lightHex: "#A5F3FC", darkHex: "#155E75"),
        .init(id: "ice_blue",     name: "Ice",         hex: "#00C8FF", lightHex: "#BAE6FD", darkHex: "#0369A1"),
        .init(id: "navy",         name: "Navy",        hex: "#3D5AFE", lightHex: "#C7D2FE", darkHex: "#1E1B4B"),
        // Greens & Mints
        .init(id: "emerald",      name: "Emerald",     hex: "#10B981", lightHex: "#A7F3D0", darkHex: "#065F46"),
        .init(id: "mint",         name: "Mint",        hex: "#2DD4BF", lightHex: "#99F6E4", darkHex: "#115E59"),
        .init(id: "lime",         name: "Lime",        hex: "#84CC16", lightHex: "#D9F99D", darkHex: "#3F6212"),
        // Purples & Violets
        .init(id: "violet",       name: "Violet",      hex: "#A855F7", lightHex: "#E9D5FF", darkHex: "#6B21A8"),
        .init(id: "electric",     name: "Electric",    hex: "#6366F1", lightHex: "#C7D2FE", darkHex: "#3730A3"),
        .init(id: "neon_purple",  name: "Neon",        hex: "#D946EF", lightHex: "#F5D0FE", darkHex: "#86198F"),
        .init(id: "lavender",     name: "Lavender",    hex: "#818CF8", lightHex: "#E0E7FF", darkHex: "#312E81"),
        // Reds, Pinks & Warm Tones
        .init(id: "crimson",      name: "Crimson",     hex: "#EF4444", lightHex: "#FCA5A5", darkHex: "#991B1B"),
        .init(id: "ruby",         name: "Ruby",        hex: "#E11D48", lightHex: "#FECDD3", darkHex: "#881337"),
        .init(id: "rose",         name: "Rose",        hex: "#FB7185", lightHex: "#FFE4E6", darkHex: "#9F1239"),
        .init(id: "hot_pink",     name: "Pink",        hex: "#FF0099", lightHex: "#FBCFE8", darkHex: "#831843"),
        .init(id: "orange",       name: "Orange",      hex: "#F97316", lightHex: "#FED7AA", darkHex: "#9A3412"),
        .init(id: "coral",        name: "Coral",       hex: "#FB923C", lightHex: "#FFEDD5", darkHex: "#9C4221"),
        .init(id: "amber",        name: "Amber",       hex: "#F59E0B", lightHex: "#FDE68A", darkHex: "#92400E"),
        // Neutrals & Clean Metallics
        .init(id: "silver",       name: "Silver",      hex: "#94A3B8", lightHex: "#E2E8F0", darkHex: "#475569"),
        .init(id: "white",        name: "White",       hex: "#F1F5F9", lightHex: "#FFFFFF", darkHex: "#64748B"),
    ]

    static let bgPresets: [CobaltColorPreset] = [
        // Clásicos Nocturnos
        .init(id: "bg_dark",        name: "Classic",     hex: "#08090B"),
        .init(id: "bg_onyx",        name: "Onyx",        hex: "#121316"),
        .init(id: "bg_charcoal",    name: "Charcoal",    hex: "#181A20"),
        // Azules Profundos
        .init(id: "bg_midnight",    name: "Midnight",    hex: "#090D17"),
        .init(id: "bg_navy",        name: "Dark Navy",   hex: "#050912"),
        .init(id: "bg_ocean",       name: "Abyss",       hex: "#040E18"),
        .init(id: "bg_indigo",      name: "Deep Indigo", hex: "#08091A"),
        // Púrpuras / Ciruela
        .init(id: "bg_deep_purple", name: "Deep Purple", hex: "#0F0717"),
        .init(id: "bg_plum",        name: "Plum",        hex: "#180B18"),
        // Verdes Oscuros
        .init(id: "bg_emerald",     name: "Dark Emerald",hex: "#05120B"),
        .init(id: "bg_forest",      name: "Forest",      hex: "#07140B"),
        // Rojos / Borgoña
        .init(id: "bg_crimson",     name: "Dark Blood",  hex: "#160606"),
        .init(id: "bg_maroon",      name: "Maroon",      hex: "#1A0909"),
        .init(id: "bg_chocolate",   name: "Cocoa",       hex: "#140A06"),
        // Dorado Nocturno
        .init(id: "bg_gold_dark",   name: "Dark Gold",   hex: "#141007")
    ]
}

// MARK: - Central Accent & Theme Store
final class AccentColorStore: ObservableObject {
    static let shared = AccentColorStore()

    private let storageKey = "cobalt.accent.color.preset.id"
    private let bgStorageKey = "cobalt.bg.color.preset.id"

    @Published private(set) var current: CobaltColorPreset
    @Published private(set) var currentBg: CobaltColorPreset

    private init() {
        let savedID = UserDefaults.standard.string(forKey: "cobalt.accent.color.preset.id") ?? "gold"
        current = CobaltColorPreset.presets.first { $0.id == savedID } ?? CobaltColorPreset.presets[0]

        let savedBgID = UserDefaults.standard.string(forKey: "cobalt.bg.color.preset.id") ?? "bg_dark"
        currentBg = CobaltColorPreset.bgPresets.first { $0.id == savedBgID } ?? CobaltColorPreset.bgPresets[0]
    }

    func select(_ preset: CobaltColorPreset) {
        objectWillChange.send()
        current = preset
        UserDefaults.standard.set(preset.id, forKey: storageKey)
    }

    func selectBg(_ preset: CobaltColorPreset) {
        objectWillChange.send()
        currentBg = preset
        UserDefaults.standard.set(preset.id, forKey: bgStorageKey)
    }

    // Dynamic color tokens
    var accentColor: Color { current.color }
    var accentLight: Color { current.lightColor }
    var accentDark: Color { current.darkColor }
    var accentGlow: Color { accentColor.opacity(0.18) }
    var bgColor: Color { currentBg.color }
    var surfaceColor: Color { Color(hex: "#0F1116").opacity(0.85) }

    // Dynamic gradients
    var borderGradient: LinearGradient {
        LinearGradient(
            colors: [
                accentLight.opacity(0.85),
                accentColor.opacity(0.60),
                accentDark.opacity(0.20),
                accentColor.opacity(0.70)
            ],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }

    var activeTabGradient: LinearGradient {
        LinearGradient(
            colors: [accentLight, accentColor, accentDark],
            startPoint: .top,
            endPoint: .bottom
        )
    }

    var textGradient: LinearGradient {
        LinearGradient(
            colors: [accentLight, accentColor, accentDark],
            startPoint: .top,
            endPoint: .bottom
        )
    }

    var dividerGradient: LinearGradient {
        LinearGradient(
            colors: [
                Color.clear,
                accentColor.opacity(0.4),
                accentLight.opacity(0.9),
                accentColor.opacity(0.4),
                Color.clear
            ],
            startPoint: .leading,
            endPoint: .trailing
        )
    }
}

// MARK: - Professional Typography System
/// High-technology, professional and balanced typography scale for COBALT V6.
struct CobaltTypography {
    /// Hero title ("PERFILES COBALT")
    static let heroTitle = Font.system(size: 24, weight: .bold, design: .rounded)
    /// Screen & Section titles ("Panel de control", "Apariencia")
    static let screenTitle = Font.system(size: 20, weight: .bold, design: .rounded)
    /// Subtitles ("Selecciona tu versión del juego", "FREE FIRE MAX")
    static let subtitle = Font.system(size: 13, weight: .medium, design: .default)
    /// Card Titles ("FREE FIRE TH", "EA-8SM")
    static let cardTitle = Font.system(size: 15, weight: .semibold, design: .default)
    /// Card Secondary info ("Abrir panel de control", "Licencia vinculada")
    static let cardSubtitle = Font.system(size: 12, weight: .regular, design: .default)
    /// Patch Row titles ("AIMBOT CABEZA (ANTENA)")
    static let rowTitle = Font.system(size: 13, weight: .semibold, design: .default)
    /// Category Tab buttons ("AIMBOT", "HOLO ARMAS", "ESP", "HOLO PJ")
    static let tabTitle = Font.system(size: 12, weight: .bold, design: .rounded)
    /// Prominent numeric stats ("1,593,820")
    static let statNumber = Font.system(size: 20, weight: .heavy, design: .rounded)
    /// Stat sub-labels ("días", "Vence:")
    static let statLabel = Font.system(size: 11, weight: .medium, design: .default)
    /// Status capsules ("Activo", "Sistema en línea")
    static let badgeText = Font.system(size: 11, weight: .bold, design: .rounded)
    /// Footer & micro metadata ("COBALT V6 · Versión 6.0")
    static let footer = Font.system(size: 10, weight: .medium, design: .default)
}

// MARK: - Moon Place Theme Compatibility Layer
enum MoonPlaceTheme {
    static var background: Color { AccentColorStore.shared.bgColor }
    static var surface: Color { AccentColorStore.shared.surfaceColor }
    static var surfaceSecondary: Color { Color(hex: "#14151B") }
    static var surfaceHighlight: Color { Color.white.opacity(0.04) }
    static var border: Color { AccentColorStore.shared.accentColor }

    // Dynamic Accents mapped to active theme
    static var goldLight: Color { AccentColorStore.shared.accentLight }
    static var goldPrimary: Color { AccentColorStore.shared.accentColor }
    static var goldMedium: Color { AccentColorStore.shared.accentColor }
    static var goldDark: Color { AccentColorStore.shared.accentDark }
    static var goldDeep: Color { AccentColorStore.shared.accentDark.opacity(0.8) }

    static var accent: Color { AccentColorStore.shared.accentColor }
    static var accentBlue: Color { AccentColorStore.shared.accentColor }
    static let danger = Color(hex: "#E53935")
    static let success = Color(hex: "#22C55E")

    static let textPrimary = Color.white
    static let textSecondary = Color(hex: "#9E9E9E")

    // Dynamic Gradients
    static var goldGradient: LinearGradient { AccentColorStore.shared.activeTabGradient }
    static var goldBorderGradient: LinearGradient { AccentColorStore.shared.borderGradient }
    static var goldActiveTabGradient: LinearGradient { AccentColorStore.shared.activeTabGradient }
    static var goldTextGradient: LinearGradient { AccentColorStore.shared.textGradient }

    static var heroGradient: LinearGradient { AccentColorStore.shared.activeTabGradient }
    static var buttonGradient: LinearGradient { AccentColorStore.shared.activeTabGradient }

    static var backgroundGradient: LinearGradient {
        LinearGradient(
            colors: [AccentColorStore.shared.bgColor, Color(hex: "#0A0B0E")],
            startPoint: .top,
            endPoint: .bottom
        )
    }

    static let cornerRadius: CGFloat = 18
}

// MARK: - Dynamic Night Surface Card Modifier
struct CobaltCardModifier: ViewModifier {
    @ObservedObject private var theme = AccentColorStore.shared
    var cornerRadius: CGFloat = 18
    var innerPadding: CGFloat = 16

    func body(content: Content) -> some View {
        content
            .padding(innerPadding)
            .background(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .fill(Color(hex: "#0F1116").opacity(0.84))
                    .overlay(
                        RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                            .strokeBorder(theme.borderGradient, lineWidth: 1.0)
                    )
                    .shadow(color: theme.accentGlow, radius: 6, x: 0, y: 1)
            )
    }
}

// MARK: - Glow Modifier
private struct MoonPlaceGlowModifier: ViewModifier {
    var color: Color
    var radius: CGFloat

    func body(content: Content) -> some View {
        content
            .shadow(color: color.opacity(0.25), radius: radius)
    }
}

extension View {
    /// Controlled neon glow matching the active theme accent.
    func moonGlow(_ color: Color = AccentColorStore.shared.accentColor, radius: CGFloat = 6) -> some View {
        modifier(MoonPlaceGlowModifier(color: color, radius: radius))
    }

    /// Primary dynamic luxury card look with adaptive border and dark night frosted glass.
    func cobaltCard(cornerRadius: CGFloat = 18, innerPadding: CGFloat = 16) -> some View {
        modifier(CobaltCardModifier(cornerRadius: cornerRadius, innerPadding: innerPadding))
    }

    /// Compatibility alias for cobaltCard
    func cobaltGoldCard(cornerRadius: CGFloat = 18, innerPadding: CGFloat = 16) -> some View {
        modifier(CobaltCardModifier(cornerRadius: cornerRadius, innerPadding: innerPadding))
    }

    func moonCard() -> some View {
        modifier(CobaltCardModifier())
    }
}

// MARK: - Dynamic Diamond Divider
struct CobaltDiamondDivider: View {
    @ObservedObject private var theme = AccentColorStore.shared

    var body: some View {
        HStack(spacing: 8) {
            LinearGradient(
                colors: [Color.clear, theme.accentColor.opacity(0.5), theme.accentLight],
                startPoint: .leading,
                endPoint: .trailing
            )
            .frame(height: 1)

            Image(systemName: "diamond.fill")
                .font(.system(size: 7))
                .foregroundStyle(theme.accentColor)
                .shadow(color: theme.accentGlow, radius: 3)

            LinearGradient(
                colors: [theme.accentLight, theme.accentColor.opacity(0.5), Color.clear],
                startPoint: .leading,
                endPoint: .trailing
            )
            .frame(height: 1)
        }
        .frame(maxWidth: 150)
        .padding(.vertical, 4)
    }
}

// MARK: - Dynamic Nocturnal Wave Ribbons Background
/// Refined dark ambient backdrop with delicate, dynamic ribbon strokes that adapt to the user's accent.
struct CobaltDynamicWavesBackground: View {
    @ObservedObject private var theme = AccentColorStore.shared

    var body: some View {
        ZStack {
            theme.bgColor
                .ignoresSafeArea()

            GeometryReader { geo in
                let w = geo.size.width
                let h = geo.size.height

                // Top-left subtle ambient gradient pool
                Path { p in
                    p.move(to: CGPoint(x: -20, y: h * 0.18))
                    p.addCurve(to: CGPoint(x: w * 0.75, y: -20),
                               control1: CGPoint(x: w * 0.15, y: h * 0.12),
                               control2: CGPoint(x: w * 0.45, y: h * 0.02))
                    p.addLine(to: CGPoint(x: -20, y: -20))
                    p.closeSubpath()
                }
                .fill(
                    LinearGradient(
                        colors: [
                            theme.accentColor.opacity(0.08),
                            theme.accentLight.opacity(0.04),
                            Color.clear
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )

                // Top-left primary ribbon stroke
                Path { p in
                    p.move(to: CGPoint(x: -10, y: h * 0.15))
                    p.addCurve(to: CGPoint(x: w * 0.85, y: -10),
                               control1: CGPoint(x: w * 0.18, y: h * 0.10),
                               control2: CGPoint(x: w * 0.48, y: h * 0.01))
                }
                .stroke(
                    LinearGradient(
                        colors: [
                            theme.accentLight.opacity(0.35),
                            theme.accentColor.opacity(0.20),
                            Color.clear
                        ],
                        startPoint: .leading,
                        endPoint: .trailing
                    ),
                    lineWidth: 2
                )
                .blur(radius: 1.2)

                // Second subtle top ribbon
                Path { p in
                    p.move(to: CGPoint(x: -10, y: h * 0.12))
                    p.addCurve(to: CGPoint(x: w * 0.65, y: -10),
                               control1: CGPoint(x: w * 0.12, y: h * 0.07),
                               control2: CGPoint(x: w * 0.38, y: -5))
                }
                .stroke(
                    LinearGradient(
                        colors: [
                            theme.accentColor.opacity(0.18),
                            theme.accentDark.opacity(0.08),
                            Color.clear
                        ],
                        startPoint: .leading,
                        endPoint: .trailing
                    ),
                    lineWidth: 1
                )

                // Bottom-right subtle ambient gradient pool
                Path { p in
                    p.move(to: CGPoint(x: w * 0.15, y: h + 20))
                    p.addCurve(to: CGPoint(x: w + 20, y: h * 0.82),
                               control1: CGPoint(x: w * 0.55, y: h * 0.98),
                               control2: CGPoint(x: w * 0.85, y: h * 0.90))
                    p.addLine(to: CGPoint(x: w + 20, y: h + 20))
                    p.closeSubpath()
                }
                .fill(
                    LinearGradient(
                        colors: [
                            Color.clear,
                            theme.accentColor.opacity(0.04),
                            theme.accentLight.opacity(0.08)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )

                // Bottom-right primary ribbon stroke
                Path { p in
                    p.move(to: CGPoint(x: w * 0.1, y: h + 10))
                    p.addCurve(to: CGPoint(x: w + 10, y: h * 0.84),
                               control1: CGPoint(x: w * 0.5, y: h * 0.97),
                               control2: CGPoint(x: w * 0.82, y: h * 0.88))
                }
                .stroke(
                    LinearGradient(
                        colors: [
                            Color.clear,
                            theme.accentColor.opacity(0.20),
                            theme.accentLight.opacity(0.35)
                        ],
                        startPoint: .leading,
                        endPoint: .trailing
                    ),
                    lineWidth: 2
                )
                .blur(radius: 1.2)

                // Second subtle bottom ribbon
                Path { p in
                    p.move(to: CGPoint(x: w * 0.35, y: h + 10))
                    p.addCurve(to: CGPoint(x: w + 10, y: h * 0.89),
                               control1: CGPoint(x: w * 0.65, y: h * 0.99),
                               control2: CGPoint(x: w * 0.88, y: h * 0.94))
                }
                .stroke(
                    LinearGradient(
                        colors: [
                            Color.clear,
                            theme.accentDark.opacity(0.08),
                            theme.accentColor.opacity(0.18)
                        ],
                        startPoint: .leading,
                        endPoint: .trailing
                    ),
                    lineWidth: 1
                )
            }
            .ignoresSafeArea()
            .allowsHitTesting(false)
        }
    }
}

// Backward compatibility alias
typealias CobaltGoldWavesBackground = CobaltDynamicWavesBackground

struct MoonPlaceParticleField: View {
    var body: some View {
        Color.clear.allowsHitTesting(false)
    }
}
