import Foundation

/// Computed statistics derived from user progress.
struct GameStatistics: Equatable {
    let totalPresses: Int
    let mostCommonRarity: EventRarity?
    let legendaryCount: Int
    let impossibleCount: Int
    let longestSession: Int
    let luckScore: Double
    let collectionPercentage: Double
    let uniqueEventsFound: Int
    let totalAchievements: Int
    let unlockedAchievements: Int
    let rareEventsFound: Int

    static func from(progress: UserProgress, totalAchievements: Int) -> GameStatistics {
        let mostCommon = progress.rarityCounts.max(by: { $0.value < $1.value })?.key
        return GameStatistics(
            totalPresses: progress.totalPresses,
            mostCommonRarity: mostCommon,
            legendaryCount: progress.legendaryEventsFound,
            impossibleCount: progress.impossibleEventsFound,
            longestSession: progress.longestSessionPresses,
            luckScore: progress.luckScore,
            collectionPercentage: progress.collectionPercentage,
            uniqueEventsFound: progress.uniqueEventsFound,
            totalAchievements: totalAchievements,
            unlockedAchievements: progress.unlockedAchievementIDs.count,
            rareEventsFound: progress.rareEventsFound
        )
    }
}
