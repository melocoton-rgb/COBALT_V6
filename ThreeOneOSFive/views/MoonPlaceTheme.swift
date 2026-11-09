import SwiftUI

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

// MARK: - Moon Place Theme
/// Central design system for the COBALT Luxury Black & Gold interface.
enum MoonPlaceTheme {
    // MARK: Core palette
    static let background = Color(hex: "#060709")
    static let surface = Color(hex: "#101014").opacity(0.85)
    static let surfaceSecondary = Color(hex: "#14151B")
    static let surfaceHighlight = Color.white.opacity(0.04)
    static let border = Color(hex: "#D49A38")

    // Luxury Gold Accents
    static let goldLight   = Color(hex: "#FFF4B8")
    static let goldPrimary = Color(hex: "#F5C242")
    static let goldMedium  = Color(hex: "#E5A93C")
    static let goldDark    = Color(hex: "#9E6E1A")
    static let goldDeep    = Color(hex: "#4E360F")

    static var accent: Color { goldMedium }
    static var accentBlue: Color { goldMedium }
    static let danger = Color(hex: "#E53935")
    static let success = Color(hex: "#22C55E")

    static let textPrimary = Color(hex: "#FFFFFF")
    static let textSecondary = Color(hex: "#9E9E9E")

    // MARK: Gradients
    static let goldGradient = LinearGradient(
        colors: [goldLight, goldMedium, goldDark],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )

    static let goldBorderGradient = LinearGradient(
        colors: [
            Color(hex: "#FFECA0"),
            Color(hex: "#D49A38"),
            Color(hex: "#4E360F"),
            Color(hex: "#E5A93C")
        ],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )

    static let goldActiveTabGradient = LinearGradient(
        colors: [
            Color(hex: "#FFF4B8"),
            Color(hex: "#F5C242"),
            Color(hex: "#D99318")
        ],
        startPoint: .top,
        endPoint: .bottom
    )

    static let goldTextGradient = LinearGradient(
        colors: [
            Color(hex: "#FFF7C2"),
            Color(hex: "#E8B244"),
            Color(hex: "#9C6A18")
        ],
        startPoint: .top,
        endPoint: .bottom
    )

    static let heroGradient = goldGradient
    static let buttonGradient = goldGradient

    static let backgroundGradient = LinearGradient(
        colors: [background, Color(hex: "#0A0B0E")],
        startPoint: .top,
        endPoint: .bottom
    )

    // MARK: Metrics
    static let cornerRadius: CGFloat = 18
}

// MARK: - Luxury Card Modifier
struct CobaltGoldCardModifier: ViewModifier {
    var cornerRadius: CGFloat = 18
    var innerPadding: CGFloat = 16

    func body(content: Content) -> some View {
        content
            .padding(innerPadding)
            .background(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .fill(Color(hex: "#101014").opacity(0.85))
                    .overlay(
                        RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                            .strokeBorder(MoonPlaceTheme.goldBorderGradient, lineWidth: 1.3)
                    )
                    .shadow(color: Color(hex: "#E5A93C").opacity(0.32), radius: 8, x: 0, y: 1)
            )
    }
}

// MARK: - Glow Modifier
private struct MoonPlaceGlowModifier: ViewModifier {
    var color: Color
    var radius: CGFloat

    func body(content: Content) -> some View {
        content
            .shadow(color: color.opacity(0.35), radius: radius)
    }
}

extension View {
    /// Soft golden neon glow used across the COBALT interface.
    func moonGlow(_ color: Color = MoonPlaceTheme.goldMedium, radius: CGFloat = 8) -> some View {
        modifier(MoonPlaceGlowModifier(color: color, radius: radius))
    }

    /// Luxury gold card look with glowing borders.
    func cobaltGoldCard(cornerRadius: CGFloat = 18, innerPadding: CGFloat = 16) -> some View {
        modifier(CobaltGoldCardModifier(cornerRadius: cornerRadius, innerPadding: innerPadding))
    }

    func moonCard() -> some View {
        modifier(CobaltGoldCardModifier())
    }
}

// MARK: - Diamond Divider
struct CobaltDiamondDivider: View {
    var body: some View {
        HStack(spacing: 8) {
            LinearGradient(
                colors: [Color.clear, Color(hex: "#D49A38").opacity(0.6), Color(hex: "#FFF2A3")],
                startPoint: .leading,
                endPoint: .trailing
            )
            .frame(height: 1)

            Image(systemName: "diamond.fill")
                .font(.system(size: 8))
                .foregroundStyle(Color(hex: "#F5C242"))
                .shadow(color: Color(hex: "#E5A93C").opacity(0.6), radius: 3)

            LinearGradient(
                colors: [Color(hex: "#FFF2A3"), Color(hex: "#D49A38").opacity(0.6), Color.clear],
                startPoint: .leading,
                endPoint: .trailing
            )
            .frame(height: 1)
        }
        .frame(maxWidth: 160)
        .padding(.vertical, 4)
    }
}

// MARK: - Luxury Golden Wave Ribbons Background
struct CobaltGoldWavesBackground: View {
    var body: some View {
        ZStack {
            Color(hex: "#060709")
                .ignoresSafeArea()

            GeometryReader { geo in
                let w = geo.size.width
                let h = geo.size.height

                // Top-left golden wave ribbon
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
                            Color(hex: "#D49A38").opacity(0.28),
                            Color(hex: "#E5A93C").opacity(0.12),
                            Color.clear
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )

                // Top-left dynamic ribbon stroke
                Path { p in
                    p.move(to: CGPoint(x: -10, y: h * 0.15))
                    p.addCurve(to: CGPoint(x: w * 0.85, y: -10),
                               control1: CGPoint(x: w * 0.18, y: h * 0.10),
                               control2: CGPoint(x: w * 0.48, y: h * 0.01))
                }
                .stroke(
                    LinearGradient(
                        colors: [
                            Color(hex: "#FFF4B8").opacity(0.7),
                            Color(hex: "#E5A93C").opacity(0.5),
                            Color.clear
                        ],
                        startPoint: .leading,
                        endPoint: .trailing
                    ),
                    lineWidth: 3
                )
                .blur(radius: 1)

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
                            Color(hex: "#E5A93C").opacity(0.4),
                            Color(hex: "#AA751E").opacity(0.2),
                            Color.clear
                        ],
                        startPoint: .leading,
                        endPoint: .trailing
                    ),
                    lineWidth: 1.5
                )

                // Bottom-right golden wave ribbon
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
                            Color(hex: "#E5A93C").opacity(0.12),
                            Color(hex: "#D49A38").opacity(0.25)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )

                // Bottom-right dynamic ribbon stroke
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
                            Color(hex: "#E5A93C").opacity(0.5),
                            Color(hex: "#FFF4B8").opacity(0.8)
                        ],
                        startPoint: .leading,
                        endPoint: .trailing
                    ),
                    lineWidth: 3
                )
                .blur(radius: 1)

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
                            Color(hex: "#AA751E").opacity(0.2),
                            Color(hex: "#E5A93C").opacity(0.4)
                        ],
                        startPoint: .leading,
                        endPoint: .trailing
                    ),
                    lineWidth: 1.5
                )
            }
            .ignoresSafeArea()
            .allowsHitTesting(false)
        }
    }
}

struct MoonPlaceParticleField: View {
    var body: some View {
        Color.clear.allowsHitTesting(false)
    }
}
