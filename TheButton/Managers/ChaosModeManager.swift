import SwiftUI

/// Manages Chaos Mode visual and behavioral state.
@MainActor
final class ChaosModeManager: ObservableObject {
    @Published var isActive = false
    @Published var rotationAngle: Double = 0
    @Published var backgroundHue: Double = 0
    @Published var floatingEmojis: [FloatingEmoji] = []
    @Published var uiOffset: CGSize = .zero

    private var animationTask: Task<Void, Never>?

    struct FloatingEmoji: Identifiable {
        let id = UUID()
        var emoji: String
        var position: CGPoint
        var velocity: CGSize
    }

    private let chaosEmojis = ["🎉", "🔥", "💀", "🦆", "👽", "🐱", "👻", "😂", "✨", "🎲", "🌈", "💥"]

    func activate() {
        guard !isActive else { return }
        isActive = true
        startChaosLoop()
    }

    func deactivate() {
        isActive = false
        animationTask?.cancel()
        animationTask = nil
        rotationAngle = 0
        backgroundHue = 0
        floatingEmojis = []
        uiOffset = .zero
    }

    private func startChaosLoop() {
        animationTask?.cancel()
        animationTask = Task { @MainActor in
            while !Task.isCancelled && isActive {
                withAnimation(.easeInOut(duration: 2)) {
                    rotationAngle = Double.random(in: -5...5)
                    backgroundHue = Double.random(in: 0...1)
                    uiOffset = CGSize(
                        width: CGFloat.random(in: -10...10),
                        height: CGFloat.random(in: -10...10)
                    )
                }

                if floatingEmojis.count < 15 {
                    let emoji = FloatingEmoji(
                        emoji: chaosEmojis.randomElement() ?? "🎉",
                        position: CGPoint(
                            x: CGFloat.random(in: 20...350),
                            y: CGFloat.random(in: 50...700)
                        ),
                        velocity: CGSize(
                            width: CGFloat.random(in: -2...2),
                            height: CGFloat.random(in: -3...1)
                        )
                    )
                    floatingEmojis.append(emoji)
                }

                updateFloatingEmojis()

                try? await Task.sleep(for: .milliseconds(500))
            }
        }
    }

    private func updateFloatingEmojis() {
        floatingEmojis = floatingEmojis.compactMap { emoji in
            var updated = emoji
            updated.position.x += updated.velocity.width
            updated.position.y += updated.velocity.height
            guard updated.position.y > -50 && updated.position.y < 900 else { return nil }
            return updated
        }
    }
}
