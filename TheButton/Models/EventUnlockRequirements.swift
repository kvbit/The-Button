import Foundation

/// Requirements that must be met before an event can appear in the pool.
struct EventUnlockRequirements: Codable, Equatable, Hashable {
    var minimumPresses: Int
    var requiredAchievements: [String]
    var requiredCollectibles: [CollectibleType: Int]
    var requiresChaosMode: Bool
    var minimumLuck: Double

    static let none = EventUnlockRequirements(minimumPresses: 0)

    /// Convenience initializer for press-count-only unlock requirements.
    init(minimumPresses: Int) {
        self.minimumPresses = minimumPresses
        self.requiredAchievements = []
        self.requiredCollectibles = [:]
        self.requiresChaosMode = false
        self.minimumLuck = 0
    }

    /// Returns true when the player meets all unlock conditions.
    func isUnlocked(progress: UserProgress) -> Bool {
        guard progress.totalPresses >= minimumPresses else { return false }
        guard !requiresChaosMode || progress.chaosModeUnlocked else { return false }
        guard progress.luckScore >= minimumLuck else { return false }

        for achievementID in requiredAchievements {
            guard progress.unlockedAchievementIDs.contains(achievementID) else { return false }
        }

        for (type, count) in requiredCollectibles {
            guard (progress.collection[type] ?? 0) >= count else { return false }
        }

        return true
    }
}
