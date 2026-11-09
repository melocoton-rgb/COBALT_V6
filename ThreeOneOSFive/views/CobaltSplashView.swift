import SwiftUI
import AVFoundation

// MARK: - Sound Engine

/// Genera sonidos sintéticos PRO sin archivos de audio externos.
/// Usa AVAudioEngine + sintetizador de tono puro con envolvente ADSR.
private final class CobaltSoundEngine {
    static let shared = CobaltSoundEngine()

    private init() {}

    /// Tono de inicio
    func playBoot() {
        // Tock sound
        AudioServicesPlaySystemSound(1104)
        let generator = UIImpactFeedbackGenerator(style: .medium)
        generator.prepare()
        generator.impactOccurred()
    }

    /// Sonido de progreso
    func playTick() {
        // Tink sound
        AudioServicesPlaySystemSound(1103)
        let generator = UIImpactFeedbackGenerator(style: .light)
        generator.prepare()
        generator.impactOccurred()
    }

    /// Sonido de completado
    func playFinish() {
        // Success sound / haptic
        let generator = UINotificationFeedbackGenerator()
        generator.prepare()
        generator.notificationOccurred(.success)
        // Play system success sound (like Apple Pay)
        AudioServicesPlaySystemSound(1407) // 1407 is usually a nice chime or 1057
    }
}

// MARK: - Particle Model

private struct SplashParticle: Identifiable {
    let id = UUID()
    var x: CGFloat
    var y: CGFloat
    let size: CGFloat
    let speed: CGFloat
    let opacity: Double
    let colorIndex: Int
}

// MARK: - CobaltSplashView

struct CobaltSplashView: View {
    @Binding var showSplash: Bool

    // Animation state
    @State private var phase = 0
    @State private var scanY: CGFloat = -1
    @State private var ring1Scale: CGFloat = 0.4
    @State private var ring2Scale: CGFloat = 0.4
    @State private var ring1Opacity: Double = 0
    @State private var ring2Opacity: Double = 0
    @State private var logoScale: CGFloat = 0.5
    @State private var logoOpacity: Double = 0
    @State private var glowPulse: Bool = false
    @State private var titleOffset: CGFloat = 30
    @State private var titleOpacity: Double = 0
    @State private var messageIndex = 0
    @State private var progress: CGFloat = 0
    @State private var progressOpacity: Double = 0
    @State private var hexOpacity: Double = 0
    @State private var particles: [SplashParticle] = []
    @State private var particleTimer: Timer?
    @State private var dotPhase: CGFloat = 0
    
    // NEW WOW EFFECTS
    @State private var shockwaveScale: CGFloat = 0.2
    @State private var shockwaveOpacity: Double = 0
    @State private var raysRotation: Double = 0
    @State private var showRays: Bool = false
    @State private var flashOpacity: Double = 0

    // Sound
    private let sound = CobaltSoundEngine.shared

    @ObservedObject private var store = AccentColorStore.shared

    private var accent: Color { store.accentColor }
    private var accentLo: Color { store.accentDark }
    private var bg: Color { store.bgColor }

    private let messages = [
        "INITIALIZING CORE",
        "LOADING MODULES",
        "VERIFYING LICENSE",
        "PREPARING COBALT",
        "SYSTEM READY"
    ]

    private let hexChars = Array("0123456789ABCDEF")

    var body: some View {
        GeometryReader { geo in
            ZStack {
                // ── Background ──────────────────────────────────────────────
                bg.ignoresSafeArea()

                // Radial ambient glow behind logo
                RadialGradient(
                    colors: [accent.opacity(0.18), Color.clear],
                    center: .center,
                    startRadius: 10,
                    endRadius: 260
                )
                .ignoresSafeArea()
                .opacity(phase >= 2 ? 1 : 0)
                .animation(.easeIn(duration: 1.2), value: phase)

                // ── Particle Field ──────────────────────────────────────────
                Canvas { ctx, size in
                    for p in particles {
                        let rect = CGRect(x: p.x - p.size/2, y: p.y - p.size/2,
                                          width: p.size, height: p.size)
                        let palette: [Color] = [accent, .white, accentLo]
                        ctx.fill(Path(ellipseIn: rect),
                                 with: .color(palette[p.colorIndex % palette.count].opacity(p.opacity)))
                    }
                }
                .ignoresSafeArea()
                .opacity(phase >= 1 ? 1 : 0)

                // ── Scan Line ───────────────────────────────────────────────
                if phase >= 1 {
                    Rectangle()
                        .fill(
                            LinearGradient(
                                colors: [Color.clear, accent.opacity(0.6), Color.clear],
                                startPoint: .top,
                                endPoint: .bottom
                            )
                        )
                        .frame(height: 3)
                        .offset(y: scanY * geo.size.height - geo.size.height / 2)
                        .ignoresSafeArea()
                        .blur(radius: 1)
                }

                // ── Rays ────────────────────────────────────────────────────
                if showRays {
                    ZStack {
                        ForEach(0..<14) { i in
                            Rectangle()
                                .fill(
                                    LinearGradient(colors: [accent.opacity(0.5), Color.clear], startPoint: .top, endPoint: .bottom)
                                )
                                .frame(width: 8, height: geo.size.height * 0.7)
                                .offset(y: -geo.size.height * 0.35)
                                .rotationEffect(.degrees(Double(i) * (360 / 14)))
                        }
                    }
                    .rotationEffect(.degrees(raysRotation))
                    .onAppear {
                        withAnimation(.linear(duration: 15).repeatForever(autoreverses: false)) {
                            raysRotation = 360
                        }
                    }
                }

                // ── Shockwave ───────────────────────────────────────────────
                Circle()
                    .strokeBorder(accent, lineWidth: 4)
                    .frame(width: 140, height: 140)
                    .scaleEffect(shockwaveScale)
                    .opacity(shockwaveOpacity)

                // ── Energy Rings ────────────────────────────────────────────
                ZStack {
                    // Outer ring
                    Circle()
                        .strokeBorder(
                            AngularGradient(
                                colors: [accent.opacity(0.9), Color.clear, accent.opacity(0.5), Color.clear],
                                center: .center
                            ),
                            lineWidth: 1.5
                        )
                        .frame(width: 220, height: 220)
                        .scaleEffect(ring1Scale)
                        .opacity(ring1Opacity)
                        .rotationEffect(.degrees(glowPulse ? 360 : 0))
                        .animation(
                            .linear(duration: 5).repeatForever(autoreverses: false),
                            value: glowPulse
                        )

                    // Inner ring (counter-rotate)
                    Circle()
                        .strokeBorder(
                            AngularGradient(
                                colors: [Color.clear, accentLo.opacity(0.7), Color.clear],
                                center: .center
                            ),
                            lineWidth: 1
                        )
                        .frame(width: 175, height: 175)
                        .scaleEffect(ring2Scale)
                        .opacity(ring2Opacity)
                        .rotationEffect(.degrees(glowPulse ? -360 : 0))
                        .animation(
                            .linear(duration: 3.5).repeatForever(autoreverses: false),
                            value: glowPulse
                        )

                    // Pulsing orbit dots (3 equidistant)
                    if phase >= 3 {
                        ForEach(0..<3) { i in
                            Circle()
                                .fill(accent)
                                .frame(width: 5, height: 5)
                                .shadow(color: accent, radius: 5)
                                .offset(y: -107)
                                .rotationEffect(.degrees(Double(dotPhase) + Double(i) * 120))
                        }
                    }

                    // ── Logo ────────────────────────────────────────────────
                    Image("CobaltLogo")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 130, height: 130)
                        .clipShape(Circle())
                        .overlay(
                            Circle()
                                .strokeBorder(accent.opacity(0.35), lineWidth: 1.5)
                        )
                        .shadow(color: accent.opacity(glowPulse ? 0.55 : 0.25), radius: glowPulse ? 22 : 10)
                        .scaleEffect(logoScale)
                        .opacity(logoOpacity)
                        .animation(
                            .easeInOut(duration: 2.0).repeatForever(autoreverses: true),
                            value: glowPulse
                        )
                }

                // ── Text Block ──────────────────────────────────────────────
                VStack(spacing: 0) {
                    Spacer()

                    VStack(spacing: 18) {

                        // Title
                        Text("COBALT")
                            .font(.system(size: 36, weight: .black, design: .monospaced))
                            .foregroundStyle(.white)
                            .tracking(14)
                            .shadow(color: accent.opacity(0.5), radius: 12)
                            .offset(y: titleOffset)
                            .opacity(titleOpacity)

                        // Status message + progress bar
                        VStack(spacing: 14) {
                            HStack(spacing: 6) {
                                Circle()
                                    .fill(accent)
                                    .frame(width: 5, height: 5)
                                    .opacity(glowPulse ? 1 : 0.3)
                                    .animation(.easeInOut(duration: 0.5).repeatForever(), value: glowPulse)

                                Text(messages[messageIndex])
                                    .font(.system(size: 11, weight: .bold, design: .monospaced))
                                    .foregroundStyle(accent)
                                    .tracking(2)
                                    .id(messageIndex)
                                    .transition(.asymmetric(
                                        insertion: .opacity.combined(with: .move(edge: .trailing)),
                                        removal: .opacity
                                    ))
                            }

                            // Progress bar
                            GeometryReader { barGeo in
                                ZStack(alignment: .leading) {
                                    // Track
                                    RoundedRectangle(cornerRadius: 2)
                                        .fill(Color.white.opacity(0.08))
                                        .frame(height: 2)

                                    // Fill
                                    RoundedRectangle(cornerRadius: 2)
                                        .fill(
                                            LinearGradient(
                                                colors: [accentLo, accent],
                                                startPoint: .leading,
                                                endPoint: .trailing
                                            )
                                        )
                                        .frame(width: barGeo.size.width * progress, height: 2)
                                        .shadow(color: accent, radius: 4)

                                    // Leading glow dot
                                    Circle()
                                        .fill(Color.white)
                                        .frame(width: 4, height: 4)
                                        .shadow(color: accent, radius: 6)
                                        .offset(x: barGeo.size.width * progress - 2)
                                }
                            }
                            .frame(width: 180, height: 2)
                        }
                        .opacity(progressOpacity)
                    }
                    .padding(.bottom, 80)
                }

                // ── Corner hex readout (decorative) ─────────────────────────
                VStack {
                    HStack {
                        Text(randomHex())
                            .font(.system(size: 9, weight: .regular, design: .monospaced))
                            .foregroundStyle(accent.opacity(0.25))
                            .opacity(hexOpacity)
                            .padding(16)
                        Spacer()
                    }
                    Spacer()
                    HStack {
                        Spacer()
                        Text("SYS::COBALT_V6.0 // BUILD_OK")
                            .font(.system(size: 9, weight: .regular, design: .monospaced))
                            .foregroundStyle(accent.opacity(0.2))
                            .opacity(hexOpacity)
                            .padding(16)
                    }
                }
                
                // ── Flash Impact ────────────────────────────────────────────
                Color.white
                    .ignoresSafeArea()
                    .opacity(flashOpacity)
            }
        }
        .onAppear {
            seedParticles()
            startParticleAnimation()
            runSequence()
        }
        .onDisappear {
            particleTimer?.invalidate()
        }
    }

    // MARK: - Sequence

    private func runSequence() {
        // 0.0s — Boot sound & Flash
        sound.playBoot()
        logoScale = 0.01 // Start tiny

        withAnimation(.linear(duration: 0.0)) { phase = 1 }
        withAnimation(.easeInOut(duration: 1.0)) { scanY = 1.1 }

        // Flash Impact
        flashOpacity = 1.0
        withAnimation(.easeOut(duration: 0.8)) {
            flashOpacity = 0.0
        }

        // 0.2s — Logo Zoom & Shockwave
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
            // WOW Zoom
            withAnimation(.spring(response: 0.6, dampingFraction: 0.45, blendDuration: 0)) {
                logoScale = 1.0
                logoOpacity = 1.0
                ring1Scale = 1.0
                ring2Scale = 1.0
                ring1Opacity = 1.0
                ring2Opacity = 1.0
            }
            
            // Shockwave explosion
            shockwaveScale = 0.8
            shockwaveOpacity = 0.8
            withAnimation(.easeOut(duration: 0.9)) {
                shockwaveScale = 4.0
                shockwaveOpacity = 0.0
            }
            
            // Rays appear
            withAnimation(.easeIn(duration: 1.0)) {
                showRays = true
            }
        }

        // 0.9s — Start continuous animations
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.9) {
            withAnimation(.linear(duration: 0.3)) { phase = 3 }
            glowPulse = true
        }

        // 1.4s — Title slides in
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.4) {
            withAnimation(.spring(response: 0.6, dampingFraction: 0.8)) {
                titleOffset = 0
                titleOpacity = 1
            }
        }

        // 1.7s — Progress + hex decorations
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.7) {
            withAnimation(.easeIn(duration: 0.4)) {
                progressOpacity = 1
                hexOpacity = 1
            }
            animateProgress()
        }
    }

    private func animateProgress() {
        let stepDuration: Double = 0.75

        for i in 0 ..< messages.count {
            DispatchQueue.main.asyncAfter(deadline: .now() + Double(i) * stepDuration) {
                // Tick sound on each step
                if i > 0 { sound.playTick() }

                withAnimation(.easeInOut(duration: 0.25)) { messageIndex = i }
                withAnimation(.easeInOut(duration: stepDuration)) {
                    progress = CGFloat(i + 1) / CGFloat(messages.count)
                }

                if i == messages.count - 1 {
                    // Finish
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                        sound.playFinish()
                    }
                    DispatchQueue.main.asyncAfter(deadline: .now() + 1.4) {
                        withAnimation(.easeInOut(duration: 0.5)) { showSplash = false }
                    }
                }
            }
        }
    }

    // MARK: - Particles

    private func seedParticles() {
        particles = (0 ..< 40).map { _ in
            SplashParticle(
                x: CGFloat.random(in: 0 ... UIScreen.main.bounds.width),
                y: CGFloat.random(in: 0 ... UIScreen.main.bounds.height),
                size: CGFloat.random(in: 1.5 ... 3.5),
                speed: CGFloat.random(in: 0.2 ... 0.7),
                opacity: Double.random(in: 0.08 ... 0.35),
                colorIndex: Int.random(in: 0 ... 2)
            )
        }
    }

    private func startParticleAnimation() {
        // Orbit dots continuous rotation via TimelineView replacement
        withAnimation(.linear(duration: 0.016).repeatForever(autoreverses: false)) {
            dotPhase += 0
        }
        // Timer-driven dot orbit
        particleTimer = Timer.scheduledTimer(withTimeInterval: 1/60.0, repeats: true) { _ in
            dotPhase += 1.2
            if dotPhase >= 360 { dotPhase -= 360 }
            // Drift particles upward slowly
            for i in particles.indices {
                particles[i].y -= particles[i].speed
                if particles[i].y < -10 {
                    particles[i].y = UIScreen.main.bounds.height + 10
                    particles[i].x = CGFloat.random(in: 0 ... UIScreen.main.bounds.width)
                }
            }
        }
    }

    private func randomHex() -> String {
        (0..<32).map { _ in String(hexChars.randomElement()!) }.joined()
    }
}
