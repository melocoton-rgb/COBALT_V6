import SwiftUI

struct CobaltSplashView: View {
    @Binding var showSplash: Bool
    
    @State private var phase = 0
    @State private var outerRotation = 0.0
    @State private var innerRotation = 0.0
    @State private var dotOrbit = 0.0
    @State private var messageIndex = 0
    @State private var progress = 0.0
    
    private let messages = [
        "INITIALIZING SYSTEM",
        "LOADING USER DATA",
        "VERIFYING ACCESS",
        "PREPARING COBALT",
        "SYSTEM READY"
    ]
    
    var body: some View {
        ZStack {
            // Background
            LinearGradient(
                colors: [Color.black, MoonPlaceTheme.surface, Color.black],
                startPoint: .top,
                endPoint: .bottom
            ).ignoresSafeArea()
            
            // Ambient glow
            Circle()
                .fill(MoonPlaceTheme.accentBlue)
                .frame(width: 350, height: 350)
                .blur(radius: 120)
                .opacity(phase >= 1 ? 0.3 : 0)
            
            VStack(spacing: 60) {
                
                // Orbital Loader + Logo in the center
                ZStack {
                    // Central Logo
                    Image("CobaltLogo")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 140, height: 140)
                        .clipShape(Circle())
                        .opacity(phase >= 2 ? 1 : 0)
                        .scaleEffect(phase >= 2 ? 1 : 0.6)
                        .moonGlow(MoonPlaceTheme.accentBlue, radius: phase >= 2 ? 15 : 0)
                    
                    // Loader circling the logo
                    if phase >= 3 {
                        // Outer segmented ring
                        Circle()
                            .trim(from: 0, to: 0.75)
                            .stroke(MoonPlaceTheme.accentBlue, style: StrokeStyle(lineWidth: 3, lineCap: .round, dash: [4, 12]))
                            .frame(width: 160, height: 160)
                            .rotationEffect(.degrees(outerRotation))
                            .moonGlow(MoonPlaceTheme.accentBlue, radius: 4)
                        
                        // Inner continuous ring
                        Circle()
                            .trim(from: 0, to: 0.4)
                            .stroke(MoonPlaceTheme.accent.opacity(0.8), style: StrokeStyle(lineWidth: 2, lineCap: .round))
                            .frame(width: 140, height: 140)
                            .rotationEffect(.degrees(innerRotation))
                        
                        // Orbiting dots
                        ForEach(0..<3) { i in
                            Circle()
                                .fill(Color.white)
                                .frame(width: 6, height: 6)
                                .offset(y: -80)
                                .rotationEffect(.degrees(dotOrbit + Double(i) * 120))
                                .moonGlow(Color.white, radius: 4)
                        }
                    }
                }
                .frame(height: 180)
                
                // Title & Progress
                VStack(spacing: 20) {
                    Text("COBALT")
                        .font(.system(size: 34, weight: .black, design: .rounded))
                        .foregroundStyle(.white)
                        .tracking(10)
                        .opacity(phase >= 4 ? 1 : 0)
                        .offset(y: phase >= 4 ? 0 : 15)
                    
                    if phase >= 4 {
                        VStack(spacing: 12) {
                            Text(messages[messageIndex])
                                .font(.caption.weight(.bold))
                                .foregroundStyle(MoonPlaceTheme.accentBlue)
                                .tracking(2)
                                .id(messageIndex)
                                .transition(AnyTransition.opacity.combined(with: AnyTransition.scale(scale: 0.9)))
                            
                            // Secondary Progress Bar
                            GeometryReader { geo in
                                ZStack(alignment: .leading) {
                                    Capsule()
                                        .fill(Color.white.opacity(0.1))
                                        .frame(height: 3)
                                    
                                    Capsule()
                                        .fill(LinearGradient(colors: [MoonPlaceTheme.accent, MoonPlaceTheme.accentBlue], startPoint: .leading, endPoint: .trailing))
                                        .frame(width: geo.size.width * progress, height: 3)
                                        .moonGlow(MoonPlaceTheme.accentBlue, radius: 3)
                                }
                            }
                            .frame(width: 140, height: 3)
                        }
                        .transition(.opacity)
                    }
                }
            }
        }
        .onAppear {
            runSequence()
        }
    }
    
    private func runSequence() {
        // Step 1: Ambient light
        withAnimation(.easeIn(duration: 0.6)) { phase = 1 }
        
        // Step 2: Logo appears
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) {
            withAnimation(.spring(response: 0.8, dampingFraction: 0.7)) { phase = 2 }
        }
        
        // Step 3: Rings appear
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.2) {
            withAnimation(.easeOut(duration: 0.6)) { phase = 3 }
            
            // Spin animations
            withAnimation(.linear(duration: 4).repeatForever(autoreverses: false)) {
                outerRotation = 360
            }
            withAnimation(.linear(duration: 3).repeatForever(autoreverses: false)) {
                innerRotation = -360
            }
            withAnimation(.linear(duration: 2.5).repeatForever(autoreverses: false)) {
                dotOrbit = 360
            }
        }
        
        // Step 4: Text & Sequence
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.8) {
            withAnimation(.easeOut(duration: 0.6)) { phase = 4 }
            animateProgress()
        }
    }
    
    private func animateProgress() {
        let totalSteps = messages.count
        let stepDuration = 0.8
        
        for i in 0..<totalSteps {
            DispatchQueue.main.asyncAfter(deadline: .now() + Double(i) * stepDuration) {
                withAnimation(.easeInOut(duration: 0.3)) {
                    messageIndex = i
                }
                withAnimation(.linear(duration: stepDuration)) {
                    progress = Double(i + 1) / Double(totalSteps)
                }
                
                if i == totalSteps - 1 {
                    // Finish
                    DispatchQueue.main.asyncAfter(deadline: .now() + 1.2) {
                        withAnimation(.easeInOut(duration: 0.6)) {
                            showSplash = false
                        }
                    }
                }
            }
        }
    }
}
