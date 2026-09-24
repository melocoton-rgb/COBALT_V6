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
/// Central design system for the Moon Place interface.
enum MoonPlaceTheme {
    // MARK: Core palette
    static let background = Color(hex: "#08090B")
    static let surface = Color(hex: "#111318")
    static let surfaceSecondary = Color(hex: "#181B22")
    static let surfaceHighlight = Color.white.opacity(0.04)
    static let border = Color(hex: "#272B34")

    static var accent: Color { AccentColorStore.shared.accentColor }
    static var accentBlue: Color { AccentColorStore.shared.accentColor } // Unified accent
    static let danger = Color(red: 0.95, green: 0.20, blue: 0.20)
    static let success = Color(red: 0.20, green: 0.90, blue: 0.40)

    static let textPrimary = Color(hex: "#F5F7FA")
    static let textSecondary = Color(hex: "#9299A6")

    // MARK: Gradients (Flattened for sober look)
    static let heroGradient = LinearGradient(
        colors: [accent, accent],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )

    static let buttonGradient = LinearGradient(
        colors: [accent, accent],
        startPoint: .leading,
        endPoint: .trailing
    )

    static let backgroundGradient = LinearGradient(
        colors: [background, background],
        startPoint: .top,
        endPoint: .bottom
    )

    // MARK: Metrics
    static let cornerRadius: CGFloat = 14 // Slightly more sober radius
}

// MARK: - Glow
private struct MoonPlaceGlowModifier: ViewModifier {
    var color: Color
    var radius: CGFloat

    func body(content: Content) -> some View {
        // Reduced glow intensity as requested
        content
            .shadow(color: color.opacity(0.15), radius: radius / 2)
    }
}

extension View {
    /// Soft neon glow used across the Moon Place interface.
    func moonGlow(_ color: Color = MoonPlaceTheme.accent, radius: CGFloat = 10) -> some View {
        modifier(MoonPlaceGlowModifier(color: color, radius: radius))
    }
}

// MARK: - Card container
private struct MoonPlaceCardModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .padding(16)
            .background(
                RoundedRectangle(cornerRadius: MoonPlaceTheme.cornerRadius, style: .continuous)
                    .fill(MoonPlaceTheme.surface)
                    .overlay(
                        RoundedRectangle(cornerRadius: MoonPlaceTheme.cornerRadius, style: .continuous)
                            .strokeBorder(MoonPlaceTheme.border, lineWidth: 1)
                    )
            )
    }
}

extension View {
    /// Premium dark card look for panels and rows.
    func moonCard() -> some View {
        modifier(MoonPlaceCardModifier())
    }
}

// MARK: - Particle field
private struct MoonPlaceParticle: Identifiable {
    let id = UUID()
    let x: Double          // 0...1 relative width
    let yOffset: Double    // extra travel above the top edge
    let radius: Double
    let speed: Double
    let phase: Double
    let colorIndex: Int
}

/// Lightweight animated particle field (~22 Canvas particles, 30 fps cap, GPU friendly).
struct MoonPlaceParticleField: View {
    @State private var particles: [MoonPlaceParticle] = []

    private static let palette: [Color] = [
        MoonPlaceTheme.accent,
        MoonPlaceTheme.accentBlue,
        Color(red: 0.2, green: 0.7, blue: 1.0)
    ]

    var body: some View {
        // Particles removed/disabled as requested to avoid excessive decorative animations
        Color.clear
            .allowsHitTesting(false)
    }

    private func seed() {
        // No-op
    }
}

