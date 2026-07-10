import SwiftUI

/// Maps event animation types to visual effect views.
struct EventEffectView: View {
    let animationType: EventAnimationType
    let isActive: Bool

    var body: some View {
        Group {
            switch animationType {
            case .confetti, .legendaryBurst, .treasureChest, .coinShower:
                ConfettiView()
            case .fireworks, .meteorShower, .bossEntrance:
                FireworksView()
            case .emojiRain, .rubberDuckFlood, .floatingCats, .toiletPaperFall:
                EmojiRainView(emojis: emojisForType(animationType))
            case .duckWalk:
                DuckWalkView()
            case .ghostAppear:
                GhostAppearView()
            case .alienLand:
                AlienLandView()
            case .fakeBlueScreen:
                FakeBlueScreenView()
            case .fakeLoading, .fakeUpdate:
                FakeLoadingView()
            case .fakeError:
                FakeErrorView()
            case .rickrollSurprise:
                RickrollView()
            case .nothingWon:
                NothingWonView()
            case .portalOpen:
                PortalView()
            case .developerMessage:
                DeveloperMessageView()
            case .fortuneReveal:
                FortuneView()
            case .luckySpin:
                LuckySpinView()
            case .mysteryBox:
                MysteryBoxView()
            case .achievementPop:
                EmptyView()
            default:
                SparkleOverlayView()
            }
        }
        .opacity(isActive ? 1 : 0)
        .animation(.easeInOut(duration: 0.3), value: isActive)
        .allowsHitTesting(false)
    }

    private func emojisForType(_ type: EventAnimationType) -> [String] {
        switch type {
        case .rubberDuckFlood: return ["🦆"]
        case .floatingCats: return ["🐱"]
        case .toiletPaperFall: return ["🧻"]
        default: return ["🎉", "✨", "🔥", "💫", "⭐", "🌟"]
        }
    }
}
