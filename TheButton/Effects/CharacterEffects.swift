import SwiftUI

/// Duck walking across the screen.
struct DuckWalkView: View {
    @State private var offsetX: CGFloat = -100

    var body: some View {
        Text("🦆")
            .font(.system(size: 60))
            .offset(x: offsetX, y: 0)
            .onAppear {
                withAnimation(.linear(duration: 4)) {
                    offsetX = UIScreen.main.bounds.width + 100
                }
            }
        .allowsHitTesting(false)
    }
}

struct GhostAppearView: View {
    @State private var opacity: Double = 0
    @State private var scale: CGFloat = 0.5

    var body: some View {
        VStack {
            Text("👻")
                .font(.system(size: 80))
                .scaleEffect(scale)
                .opacity(opacity)
            Text("Boo!")
                .font(.title.bold())
                .foregroundStyle(.white)
                .opacity(opacity)
        }
        .onAppear {
            withAnimation(AnimationPresets.springBounce) {
                opacity = 1
                scale = 1.2
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                withAnimation { opacity = 0 }
            }
        }
        .allowsHitTesting(false)
    }
}

struct AlienLandView: View {
    @State private var landed = false

    var body: some View {
        VStack(spacing: 8) {
            Text("🛸")
                .font(.system(size: 50))
                .offset(y: landed ? 0 : -300)
            Text("👽")
                .font(.system(size: 70))
                .opacity(landed ? 1 : 0)
            Text("We come in peace!")
                .font(.caption.bold())
                .foregroundStyle(.green)
                .opacity(landed ? 1 : 0)
        }
        .onAppear {
            withAnimation(.easeOut(duration: 1.5)) { landed = true }
        }
        .allowsHitTesting(false)
    }
}
