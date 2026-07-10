import SwiftUI

/// Subtle animated mesh orbs behind the home screen.
struct AmbientBackgroundView: View {
    var body: some View {
        TimelineView(.animation(minimumInterval: 1 / 30)) { timeline in
            let t = timeline.date.timeIntervalSinceReferenceDate
            Canvas { context, size in
                drawOrb(
                    context: &context,
                    center: CGPoint(
                        x: size.width * 0.2 + sin(t * 0.4) * 30,
                        y: size.height * 0.25 + cos(t * 0.35) * 40
                    ),
                    radius: 140,
                    color: AppTheme.violet.opacity(0.35)
                )
                drawOrb(
                    context: &context,
                    center: CGPoint(
                        x: size.width * 0.85 + cos(t * 0.3) * 25,
                        y: size.height * 0.55 + sin(t * 0.45) * 35
                    ),
                    radius: 120,
                    color: AppTheme.accent.opacity(0.28)
                )
                drawOrb(
                    context: &context,
                    center: CGPoint(
                        x: size.width * 0.5 + sin(t * 0.5) * 20,
                        y: size.height * 0.82 + cos(t * 0.25) * 20
                    ),
                    radius: 100,
                    color: AppTheme.cyan.opacity(0.18)
                )
            }
        }
        .ignoresSafeArea()
        .allowsHitTesting(false)
    }

    private func drawOrb(context: inout GraphicsContext, center: CGPoint, radius: CGFloat, color: Color) {
        let rect = CGRect(
            x: center.x - radius,
            y: center.y - radius,
            width: radius * 2,
            height: radius * 2
        )
        context.fill(
            Path(ellipseIn: rect),
            with: .radialGradient(
                Gradient(colors: [color, color.opacity(0)]),
                center: center,
                startRadius: 0,
                endRadius: radius
            )
        )
    }
}
