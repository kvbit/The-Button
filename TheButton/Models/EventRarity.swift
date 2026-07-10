import Foundation

/// Rarity tiers for button events with weighted probability distribution.
enum EventRarity: String, Codable, CaseIterable, Identifiable, Comparable {
    case common
    case rare
    case epic
    case legendary
    case impossible

    var id: String { rawValue }

    /// Display name for UI.
    var displayName: String {
        switch self {
        case .common: return "Common"
        case .rare: return "Rare"
        case .epic: return "Epic"
        case .legendary: return "Legendary"
        case .impossible: return "Impossible"
        }
    }

    /// Probability weight (must sum to 100 across all cases).
    var weight: Double {
        switch self {
        case .common: return 70
        case .rare: return 20
        case .epic: return 7
        case .legendary: return 2
        case .impossible: return 1
        }
    }

    /// UI accent color name for rarity badges.
    var colorName: String {
        switch self {
        case .common: return "rarityCommon"
        case .rare: return "rarityRare"
        case .epic: return "rarityEpic"
        case .legendary: return "rarityLegendary"
        case .impossible: return "rarityImpossible"
        }
    }

    /// SwiftUI-friendly color via asset or fallback.
    var sortOrder: Int {
        switch self {
        case .common: return 0
        case .rare: return 1
        case .epic: return 2
        case .legendary: return 3
        case .impossible: return 4
        }
    }

    static func < (lhs: EventRarity, rhs: EventRarity) -> Bool {
        lhs.sortOrder < rhs.sortOrder
    }

    /// Picks a random rarity based on configured weights.
    static func weightedRandom(using rng: inout some RandomNumberGenerator) -> EventRarity {
        let roll = Double.random(in: 0..<100, using: &rng)
        var cumulative = 0.0
        for rarity in EventRarity.allCases {
            cumulative += rarity.weight
            if roll < cumulative { return rarity }
        }
        return .common
    }
}
