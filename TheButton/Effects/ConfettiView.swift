import SwiftUI

/// Confetti particle for celebration effects.
struct ConfettiParticle: Identifiable {
    let id = UUID()
    var x: CGFloat
    var y: CGFloat
    var color: Color
    var rotation: Double
    var scale: CGFloat
    var velocityY: CGFloat
    var velocityX: CGFloat
}

/// Animated confetti overlay.
struct ConfettiView: View {
    @State private var particles: [ConfettiParticle] = []
    @State private var isAnimating = false

    let particleCount: Int
    let duration: TimeInterval

    init(particleCount: Int = 80, duration: TimeInterval = 3) {
        self.particleCount = particleCount
        self.duration = duration
    }

    var body: some View {
        GeometryReader { geo in
            ZStack {
                ForEach(particles) { particle in
                    RoundedRectangle(cornerRadius: 2)
                        .fill(particle.color)
                        .frame(width: 8 * particle.scale, height: 12 * particle.scale)
                        .rotationEffect(.degrees(particle.rotation))
                        .position(x: particle.x, y: particle.y)
                }
            }
            .onAppear {
                spawnParticles(in: geo.size)
                animateParticles(in: geo.size)
            }
        }
        .allowsHitTesting(false)
    }

    private func spawnParticles(in size: CGSize) {
        let colors: [Color] = [.red, .orange, .yellow, .green, .blue, .purple, .pink]
        particles = (0..<particleCount).map { _ in
            ConfettiParticle(
                x: CGFloat.random(in: 0...size.width),
                y: -20,
                color: colors.randomElement() ?? .yellow,
                rotation: Double.random(in: 0...360),
                scale: CGFloat.random(in: 0.5...1.5),
                velocityY: CGFloat.random(in: 3...8),
                velocityX: CGFloat.random(in: -3...3)
            )
        }
    }

    private func animateParticles(in size: CGSize) {
        Timer.scheduledTimer(withTimeInterval: 0.03, repeats: true) { timer in
            for i in particles.indices {
                particles[i].y += particles[i].velocityY
                particles[i].x += particles[i].velocityX
                particles[i].rotation += 5
            }
            if particles.allSatisfy({ $0.y > size.height + 50 }) {
                timer.invalidate()
            }
        }
    }
}
