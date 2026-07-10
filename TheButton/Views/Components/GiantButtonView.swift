import SwiftUI

/// The main giant pressable button — glossy, pulsing, impossible to ignore.
struct GiantButtonView: View {
    let title: String
    let isEnabled: Bool
    let buttonColor: Color
    let scale: CGFloat
    let rotation: Double
    let offset: CGSize
    let onPress: () -> Void

    @State private var isPressed = false
    @State private var pulse = false

    private let size: CGFloat = 236

    var body: some View {
        Button(action: {
            guard isEnabled else { return }
            onPress()
        }) {
            ZStack {
                // Outer pulse rings
                ForEach(0..<3, id: \.self) { ring in
                    Circle()
                        .stroke(buttonColor.opacity(0.25 - Double(ring) * 0.06), lineWidth: 2)
                        .frame(width: size + CGFloat(ring) * 28, height: size + CGFloat(ring) * 28)
                        .scaleEffect(pulse ? 1.06 : 0.94)
                        .opacity(pulse ? 0.15 : 0.45)
                        .animation(
                            .easeInOut(duration: 1.8 + Double(ring) * 0.3)
                                .repeatForever(autoreverses: true)
                                .delay(Double(ring) * 0.2),
                            value: pulse
                        )
                }

                // Drop shadow plate
                Circle()
                    .fill(buttonColor.opacity(0.35))
                    .frame(width: size, height: size)
                    .blur(radius: 24)
                    .offset(y: 14)

                // Main body
                Circle()
                    .fill(
                        AngularGradient(
                            colors: [
                                buttonColor,
                                buttonColor.opacity(0.85),
                                .white.opacity(0.35),
                                buttonColor,
                                buttonColor.opacity(0.7)
                            ],
                            center: .center
                        )
                    )
                    .frame(width: size, height: size)
                    .overlay(
                        Circle()
                            .fill(
                                RadialGradient(
                                    colors: [.white.opacity(0.45), .clear],
                                    center: UnitPoint(x: 0.32, y: 0.28),
                                    startRadius: 0,
                                    endRadius: size * 0.55
                                )
                            )
                    )
                    .overlay(
                        Circle()
                            .stroke(
                                LinearGradient(
                                    colors: [.white.opacity(0.55), .white.opacity(0.08)],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                ),
                                lineWidth: 3
                            )
                    )
                    .shadow(color: buttonColor.opacity(0.55), radius: isPressed ? 12 : 28, y: isPressed ? 4 : 12)

                VStack(spacing: 4) {
                    Text("👆")
                        .font(.system(size: 28))
                    Text("PRESS")
                        .font(.system(size: 30, weight: .black, design: .rounded))
                        .foregroundStyle(.white)
                        .shadow(color: .black.opacity(0.35), radius: 2, y: 2)
                }
            }
            .scaleEffect(isPressed ? 0.9 : scale)
            .rotationEffect(.degrees(rotation))
            .offset(offset)
            .opacity(isEnabled ? 1 : 0.55)
        }
        .buttonStyle(.plain)
        .simultaneousGesture(
            DragGesture(minimumDistance: 0)
                .onChanged { _ in
                    withAnimation(AnimationPresets.springSnappy) { isPressed = true }
                }
                .onEnded { _ in
                    withAnimation(AnimationPresets.springBounce) { isPressed = false }
                }
        )
        .onAppear { pulse = true }
        .accessibilityLabel(title)
        .accessibilityHint("Tap to trigger a random event")
    }
}
