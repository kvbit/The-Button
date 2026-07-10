import SwiftUI

/// Firework burst particle system.
struct FireworksView: View {
    @State private var bursts: [FireworkBurst] = []

    var body: some View {
        GeometryReader { geo in
            ZStack {
                ForEach(bursts) { burst in
                    ForEach(burst.particles) { p in
                        Circle()
                            .fill(p.color)
                            .frame(width: 6, height: 6)
                            .position(p.position)
                            .opacity(p.opacity)
                    }
                }
            }
            .onAppear { launchFireworks(in: geo.size) }
        }
        .allowsHitTesting(false)
    }

    private func launchFireworks(in size: CGSize) {
        for i in 0..<5 {
            DispatchQueue.main.asyncAfter(deadline: .now() + Double(i) * 0.6) {
                let center = CGPoint(
                    x: CGFloat.random(in: size.width * 0.2...size.width * 0.8),
                    y: CGFloat.random(in: size.height * 0.2...size.height * 0.5)
                )
                bursts.append(FireworkBurst(center: center))
            }
        }
    }
}

struct FireworkBurst: Identifiable {
    let id = UUID()
    let particles: [FireworkParticle]

    init(center: CGPoint) {
        let colors: [Color] = [.red, .yellow, .cyan, .pink, .orange, .white]
        particles = (0..<30).map { i in
            let angle = Double(i) / 30.0 * 2 * .pi
            let dist = CGFloat.random(in: 40...100)
            return FireworkParticle(
                position: CGPoint(
                    x: center.x + cos(angle) * dist,
                    y: center.y + sin(angle) * dist
                ),
                color: colors.randomElement() ?? .yellow,
                opacity: 1
            )
        }
    }
}

struct FireworkParticle: Identifiable {
    let id = UUID()
    var position: CGPoint
    let color: Color
    var opacity: Double
}
