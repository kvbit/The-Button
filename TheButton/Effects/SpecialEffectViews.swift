import SwiftUI

struct RickrollView: View {
    @State private var show = false

    var body: some View {
        ZStack {
            Color.black.opacity(0.85).ignoresSafeArea()
            VStack(spacing: 16) {
                Text("🎵")
                    .font(.system(size: 60))
                Text("Never Gonna Give You Up")
                    .font(.title2.bold())
                    .foregroundStyle(.white)
                Text("You know the rules and so do I...")
                    .font(.caption)
                    .foregroundStyle(.white.opacity(0.7))
            }
            .scaleEffect(show ? 1 : 0.5)
            .opacity(show ? 1 : 0)
        }
        .onAppear {
            withAnimation(AnimationPresets.springBounce) { show = true }
        }
        .allowsHitTesting(false)
    }
}

struct NothingWonView: View {
    var body: some View {
        VStack(spacing: 12) {
            Text("🎁")
                .font(.system(size: 60))
                .grayscale(1)
            Text("You won absolutely nothing!")
                .font(.title3.bold())
                .foregroundStyle(.secondary)
            Text("Better luck next tap.")
                .font(.caption)
                .foregroundStyle(.tertiary)
        }
        .padding()
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))
        .allowsHitTesting(false)
    }
}

struct PortalView: View {
    @State private var rotation: Double = 0

    var body: some View {
        ZStack {
            Circle()
                .stroke(
                    AngularGradient(colors: [.purple, .blue, .cyan, .purple], center: .center),
                    lineWidth: 8
                )
                .frame(width: 150, height: 150)
                .rotationEffect(.degrees(rotation))
            Text("🌀")
                .font(.system(size: 50))
        }
        .onAppear {
            withAnimation(AnimationPresets.spin) { rotation = 360 }
        }
        .allowsHitTesting(false)
    }
}

struct DeveloperMessageView: View {
    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: "hammer.fill")
                .font(.largeTitle)
                .foregroundStyle(.orange)
            Text("Developer Message")
                .font(.headline)
            Text("Thanks for playing The Button! You're one of the curious ones. Keep tapping. 🎲")
                .font(.caption)
                .multilineTextAlignment(.center)
                .foregroundStyle(.secondary)
        }
        .padding(24)
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))
        .allowsHitTesting(false)
    }
}

struct FortuneView: View {
    private let fortunes = [
        "A mysterious button will change your day.",
        "Luck favors the bold presser.",
        "Ducks are watching you.",
        "Your next tap will be legendary. Maybe.",
        "The button knows your secrets.",
        "Chaos mode awaits the patient.",
        "Collect them all. Every single duck.",
    ]

    var body: some View {
        VStack(spacing: 8) {
            Text("🔮")
                .font(.system(size: 40))
            Text("Your Fortune")
                .font(.headline)
            Text(fortunes.randomElement() ?? fortunes[0])
                .font(.caption)
                .multilineTextAlignment(.center)
                .italic()
        }
        .padding(20)
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 12))
        .allowsHitTesting(false)
    }
}

struct LuckySpinView: View {
    @State private var rotation: Double = 0

    var body: some View {
        ZStack {
            Circle()
                .fill(AngularGradient(colors: [.red, .yellow, .green, .blue, .purple, .red], center: .center))
                .frame(width: 120, height: 120)
                .rotationEffect(.degrees(rotation))
            Text("🎰")
                .font(.system(size: 40))
        }
        .onAppear {
            withAnimation(.easeOut(duration: 2)) { rotation = 720 }
        }
        .allowsHitTesting(false)
    }
}

struct MysteryBoxView: View {
    @State private var open = false

    var body: some View {
        Text(open ? "✨" : "📦")
            .font(.system(size: 70))
            .scaleEffect(open ? 1.5 : 1)
            .onAppear {
                withAnimation(AnimationPresets.springBounce.delay(0.5)) { open = true }
            }
        .allowsHitTesting(false)
    }
}

struct SparkleOverlayView: View {
    @State private var sparkles: Bool = false

    var body: some View {
        ZStack {
            ForEach(0..<8, id: \.self) { i in
                Image(systemName: "sparkle")
                    .foregroundStyle(.yellow)
                    .offset(
                        x: cos(Double(i) / 8 * 2 * .pi) * (sparkles ? 80 : 20),
                        y: sin(Double(i) / 8 * 2 * .pi) * (sparkles ? 80 : 20)
                    )
                    .opacity(sparkles ? 0 : 1)
            }
        }
        .onAppear {
            withAnimation(.easeOut(duration: 1)) { sparkles = true }
        }
        .allowsHitTesting(false)
    }
}
