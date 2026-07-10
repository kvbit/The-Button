import SwiftUI

/// Full-screen event result overlay presented above the tab bar.
struct EventModalOverlay: View {
    let event: ButtonEvent
    let onContinue: () -> Void
    let onShare: () -> Void

    var body: some View {
        ZStack {
            Rectangle()
                .fill(.ultraThinMaterial)
                .overlay(Color.black.opacity(0.45))
                .ignoresSafeArea()
                .onTapGesture(perform: onContinue)

            // Rarity-colored ambient glow behind card
            Circle()
                .fill(Color(rarity: event.rarity).opacity(0.25))
                .frame(width: 320, height: 320)
                .blur(radius: 60)
                .allowsHitTesting(false)

            EventResultCard(
                event: event,
                onDismiss: onContinue,
                onShare: onShare
            )
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .ignoresSafeArea()
        .transition(.opacity.combined(with: .scale(scale: 0.9)))
    }
}
