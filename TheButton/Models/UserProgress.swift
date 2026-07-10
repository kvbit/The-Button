import Foundation

/// Persistent user progress and game state.
struct UserProgress: Equatable {
    var totalPresses: Int
    var rareEventsFound: Int
    var legendaryEventsFound: Int
    var impossibleEventsFound: Int
    var unlockedEventIDs: Set<String>
    var unlockedAchievementIDs: Set<String>
    var collection: [CollectibleType: Int]
    var chaosModeUnlocked: Bool
    var chaosModeActive: Bool
    var luckScore: Double
    var longestSessionPresses: Int
    var currentSessionPresses: Int
    var rarityCounts: [EventRarity: Int]
    var lastPlayedDate: Date?
    var recentEventIDs: [String]

    static let initial = UserProgress(
        totalPresses: 0,
        rareEventsFound: 0,
        legendaryEventsFound: 0,
        impossibleEventsFound: 0,
        unlockedEventIDs: [],
        unlockedAchievementIDs: [],
        collection: [:],
        chaosModeUnlocked: false,
        chaosModeActive: false,
        luckScore: 50.0,
        longestSessionPresses: 0,
        currentSessionPresses: 0,
        rarityCounts: [:],
        lastPlayedDate: nil,
        recentEventIDs: []
    )

    /// Collection completion percentage (0–100).
    var collectionPercentage: Double {
        let totalPossible = CollectibleType.allCases.count * CollectibleType.rubberDuck.maxCount
        let collected = collection.values.reduce(0, +)
        guard totalPossible > 0 else { return 0 }
        return min(100, Double(collected) / Double(totalPossible) * 100)
    }

    /// Count of unique events discovered.
    var uniqueEventsFound: Int { unlockedEventIDs.count }

    mutating func recordEvent(_ event: ButtonEvent) {
        totalPresses += 1
        currentSessionPresses += 1
        longestSessionPresses = max(longestSessionPresses, currentSessionPresses)
        unlockedEventIDs.insert(event.id)
        rarityCounts[event.rarity, default: 0] += 1
        lastPlayedDate = Date()

        recentEventIDs.append(event.id)
        if recentEventIDs.count > 20 {
            recentEventIDs.removeFirst(recentEventIDs.count - 20)
        }

        switch event.rarity {
        case .rare, .epic:
            rareEventsFound += 1
            luckScore = min(100, luckScore + 0.5)
        case .legendary:
            legendaryEventsFound += 1
            luckScore = min(100, luckScore + 2.0)
        case .impossible:
            impossibleEventsFound += 1
            luckScore = min(100, luckScore + 5.0)
        case .common:
            luckScore = max(0, luckScore - 0.1)
        }

        if let reward = event.collectibleReward {
            collection[reward, default: 0] += 1
        }

        if totalPresses >= 1000 {
            chaosModeUnlocked = true
        }
    }

    mutating func unlockAchievement(_ id: String) {
        unlockedAchievementIDs.insert(id)
    }
}
