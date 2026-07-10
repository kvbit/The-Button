import Foundation

extension UserProgress: Codable {
    /// Custom Codable for enum-keyed dictionaries.
    enum CodingKeys: String, CodingKey {
        case totalPresses, rareEventsFound, legendaryEventsFound, impossibleEventsFound
        case unlockedEventIDs, unlockedAchievementIDs, collection, chaosModeUnlocked
        case chaosModeActive, luckScore, longestSessionPresses, currentSessionPresses
        case rarityCounts, lastPlayedDate, recentEventIDs
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        totalPresses = try container.decode(Int.self, forKey: .totalPresses)
        rareEventsFound = try container.decode(Int.self, forKey: .rareEventsFound)
        legendaryEventsFound = try container.decode(Int.self, forKey: .legendaryEventsFound)
        impossibleEventsFound = try container.decode(Int.self, forKey: .impossibleEventsFound)
        unlockedEventIDs = try container.decode(Set<String>.self, forKey: .unlockedEventIDs)
        unlockedAchievementIDs = try container.decode(Set<String>.self, forKey: .unlockedAchievementIDs)
        chaosModeUnlocked = try container.decode(Bool.self, forKey: .chaosModeUnlocked)
        chaosModeActive = try container.decode(Bool.self, forKey: .chaosModeActive)
        luckScore = try container.decode(Double.self, forKey: .luckScore)
        longestSessionPresses = try container.decode(Int.self, forKey: .longestSessionPresses)
        currentSessionPresses = try container.decode(Int.self, forKey: .currentSessionPresses)
        lastPlayedDate = try container.decodeIfPresent(Date.self, forKey: .lastPlayedDate)
        recentEventIDs = try container.decode([String].self, forKey: .recentEventIDs)

        let collectionDict = try container.decode([String: Int].self, forKey: .collection)
        collection = Dictionary(uniqueKeysWithValues: collectionDict.compactMap { key, value in
            guard let type = CollectibleType(rawValue: key) else { return nil }
            return (type, value)
        })

        let rarityDict = try container.decode([String: Int].self, forKey: .rarityCounts)
        rarityCounts = Dictionary(uniqueKeysWithValues: rarityDict.compactMap { key, value in
            guard let rarity = EventRarity(rawValue: key) else { return nil }
            return (rarity, value)
        })
    }

    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(totalPresses, forKey: .totalPresses)
        try container.encode(rareEventsFound, forKey: .rareEventsFound)
        try container.encode(legendaryEventsFound, forKey: .legendaryEventsFound)
        try container.encode(impossibleEventsFound, forKey: .impossibleEventsFound)
        try container.encode(unlockedEventIDs, forKey: .unlockedEventIDs)
        try container.encode(unlockedAchievementIDs, forKey: .unlockedAchievementIDs)
        try container.encode(chaosModeUnlocked, forKey: .chaosModeUnlocked)
        try container.encode(chaosModeActive, forKey: .chaosModeActive)
        try container.encode(luckScore, forKey: .luckScore)
        try container.encode(longestSessionPresses, forKey: .longestSessionPresses)
        try container.encode(currentSessionPresses, forKey: .currentSessionPresses)
        try container.encodeIfPresent(lastPlayedDate, forKey: .lastPlayedDate)
        try container.encode(recentEventIDs, forKey: .recentEventIDs)

        let collectionDict = Dictionary(uniqueKeysWithValues: collection.map { ($0.key.rawValue, $0.value) })
        try container.encode(collectionDict, forKey: .collection)

        let rarityDict = Dictionary(uniqueKeysWithValues: rarityCounts.map { ($0.key.rawValue, $0.value) })
        try container.encode(rarityDict, forKey: .rarityCounts)
    }
}
