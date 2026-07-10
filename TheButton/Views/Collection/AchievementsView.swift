import SwiftUI

/// Displays all achievements and unlock progress.
struct AchievementsView: View {
    @EnvironmentObject private var appState: AppState
    private let achievements = AchievementRegistry.shared.allAchievements

    var body: some View {
        NavigationStack {
            List {
                Section {
                    HStack {
                        Text("Unlocked")
                        Spacer()
                        Text("\(appState.progress.unlockedAchievementIDs.count) / \(achievements.count)")
                            .foregroundStyle(.secondary)
                    }
                }

                ForEach(achievements) { achievement in
                    AchievementRowView(
                        achievement: achievement,
                        isUnlocked: appState.progress.unlockedAchievementIDs.contains(achievement.id)
                    )
                }
            }
            .navigationTitle("Achievements")
        }
    }
}

struct AchievementRowView: View {
    let achievement: Achievement
    let isUnlocked: Bool

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: achievement.icon)
                .font(.title2)
                .foregroundStyle(isUnlocked ? .yellow : .gray)
                .frame(width: 36)

            VStack(alignment: .leading, spacing: 2) {
                Text(isUnlocked || !achievement.isSecret ? achievement.title : "???")
                    .font(.headline)
                Text(isUnlocked || !achievement.isSecret ? achievement.description : "Secret achievement")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            if isUnlocked {
                Image(systemName: "checkmark.circle.fill")
                    .foregroundStyle(.green)
            }
        }
        .opacity(isUnlocked ? 1 : 0.6)
    }
}
