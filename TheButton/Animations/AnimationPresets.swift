import SwiftUI

/// Reusable animation presets for consistent motion design.
enum AnimationPresets {
    static let springBounce = Animation.spring(response: 0.4, dampingFraction: 0.6)
    static let springSnappy = Animation.spring(response: 0.3, dampingFraction: 0.7)
    static let easeOutQuick = Animation.easeOut(duration: 0.25)
    static let easeInOutMedium = Animation.easeInOut(duration: 0.5)
    static let slowPulse = Animation.easeInOut(duration: 1.2).repeatForever(autoreverses: true)
    static let shake = Animation.default.speed(4)
    static let spin = Animation.linear(duration: 2).repeatForever(autoreverses: false)
}

/// View modifier for screen shake effect.
struct ShakeEffect: GeometryEffect {
    var amount: CGFloat = 10
    var shakes: CGFloat = 3
    var animatableData: CGFloat

    func effectValue(size: CGSize) -> ProjectionTransform {
        ProjectionTransform(
            CGAffineTransform(translationX: amount * sin(animatableData * .pi * shakes), y: 0)
        )
    }
}

extension View {
    func shake(amount: CGFloat = 10, triggers: Int) -> some View {
        modifier(ShakeModifier(amount: amount, trigger: triggers))
    }

    func glow(color: Color = .yellow, radius: CGFloat = 10) -> some View {
        self
            .shadow(color: color.opacity(0.6), radius: radius)
            .shadow(color: color.opacity(0.3), radius: radius * 2)
    }
}

private struct ShakeModifier: ViewModifier {
    let amount: CGFloat
    let trigger: Int
    @State private var shakeAmount: CGFloat = 0

    func body(content: Content) -> some View {
        content
            .modifier(ShakeEffect(amount: amount, animatableData: shakeAmount))
            .onChange(of: trigger) { _, _ in
                withAnimation(AnimationPresets.shake) {
                    shakeAmount += 1
                }
            }
    }
}
