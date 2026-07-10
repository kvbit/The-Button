import Foundation

/// Computes and formats game statistics.
final class StatisticsService {
    private let achievementRegistry = AchievementRegistry.shared

    func computeStatistics(from progress: UserProgress) -> GameStatistics {
        GameStatistics.from(
            progress: progress,
            totalAchievements: achievementRegistry.allAchievements.count
        )
    }
}
