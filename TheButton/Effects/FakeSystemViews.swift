import SwiftUI

/// Fake Windows blue screen prank overlay.
struct FakeBlueScreenView: View {
    var body: some View {
        ZStack {
            Color(red: 0.0, green: 0.33, blue: 0.65)
                .ignoresSafeArea()
            VStack(alignment: .leading, spacing: 16) {
                Text(":(")
                    .font(.system(size: 80, weight: .light))
                    .foregroundStyle(.white)
                Text("Your device ran into a problem and needs to restart.")
                    .font(.title3)
                    .foregroundStyle(.white)
                Text("Stop code: BUTTON_OVERFLOW_EXCEPTION")
                    .font(.caption)
                    .foregroundStyle(.white.opacity(0.8))
                Text("0% complete")
                    .font(.caption)
                    .foregroundStyle(.white.opacity(0.6))
                    .padding(.top, 40)
            }
            .padding(40)
        }
        .allowsHitTesting(false)
    }
}

/// Fake loading screen overlay.
struct FakeLoadingView: View {
    @State private var progress: Double = 0

    var body: some View {
        ZStack {
            Color.black.opacity(0.9).ignoresSafeArea()
            VStack(spacing: 24) {
                ProgressView()
                    .scaleEffect(2)
                    .tint(.white)
                Text("Updating The Button...")
                    .font(.title2.bold())
                    .foregroundStyle(.white)
                Text("\(Int(progress * 100))%")
                    .font(.caption)
                    .foregroundStyle(.white.opacity(0.7))
            }
        }
        .onAppear {
            Timer.scheduledTimer(withTimeInterval: 0.1, repeats: true) { timer in
                progress += 0.05
                if progress >= 1 { timer.invalidate() }
            }
        }
        .allowsHitTesting(false)
    }
}

/// Fake error dialog overlay.
struct FakeErrorView: View {
    var body: some View {
        ZStack {
            Color.black.opacity(0.5).ignoresSafeArea()
            VStack(spacing: 16) {
                Image(systemName: "exclamationmark.triangle.fill")
                    .font(.system(size: 50))
                    .foregroundStyle(.yellow)
                Text("Error")
                    .font(.title.bold())
                Text("The button has encountered an unexpected situation.")
                    .multilineTextAlignment(.center)
                Text("Error code: BTN-\(Int.random(in: 1000...9999))")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            .padding(32)
            .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 20))
            .padding(40)
        }
        .allowsHitTesting(false)
    }
}
