import SwiftUI

/// Container for mini-game presentation.
struct MiniGameContainerView: View {
    let gameType: MiniGameType
    let onComplete: (Bool) -> Void

    var body: some View {
        ZStack {
            Color.black.opacity(0.85).ignoresSafeArea()

            VStack {
                Text(gameType.displayName)
                    .font(.title2.bold())
                    .foregroundStyle(.white)
                    .padding(.top)

                switch gameType {
                case .tapFast:
                    TapFastGameView(onComplete: onComplete)
                case .catchObject:
                    CatchObjectGameView(onComplete: onComplete)
                case .memory:
                    MemoryGameView(onComplete: onComplete)
                case .reactionTest:
                    ReactionTestGameView(onComplete: onComplete)
                case .findHiddenButton:
                    FindHiddenButtonGameView(onComplete: onComplete)
                case .avoidObstacles:
                    AvoidObstaclesGameView(onComplete: onComplete)
                }
            }
        }
    }
}
