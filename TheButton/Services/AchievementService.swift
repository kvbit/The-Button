import Foundation

/// Evaluates and unlocks achievements based on user progress.
final class AchievementService {
    private let registry = AchievementRegistry.shared
    private var progressRef: UserProgress?

    func configure(progress: inout UserProgress) {
        progressRef = progress
    }

    /// Checks all achievements and returns newly unlocked ones.
    func checkAchievements(progress: inout UserProgress) -> [Achievement] {
        var newlyUnlocked: [Achievement] = []

        for achievement in registry.allAchievements {
            guard !progress.unlockedAchievementIDs.contains(achievement.id) else { continue }
            if achievement.shouldUnlock(progress: progress) {
                progress.unlockAchievement(achievement.id)
                newlyUnlocked.append(achievement)
            }
        }

        return newlyUnlocked
    }

    func allAchievements() -> [Achievement] {
        registry.allAchievements
    }
}
