import Foundation

/// Achievement definition with unlock criteria.
struct Achievement: Identifiable, Codable, Equatable, Hashable {
    let id: String
    let title: String
    let description: String
    let icon: String
    let isSecret: Bool
    let requiredPresses: Int?
    let requiredRareEvents: Int?
    let requiredLegendaryEvents: Int?
    let requiredCollectible: CollectibleType?
    let requiredCollectibleCount: Int?
    let requiresChaosMode: Bool

    init(
        id: String,
        title: String,
        description: String,
        icon: String,
        isSecret: Bool = false,
        requiredPresses: Int? = nil,
        requiredRareEvents: Int? = nil,
        requiredLegendaryEvents: Int? = nil,
        requiredCollectible: CollectibleType? = nil,
        requiredCollectibleCount: Int? = nil,
        requiresChaosMode: Bool = false
    ) {
        self.id = id
        self.title = title
        self.description = description
        self.icon = icon
        self.isSecret = isSecret
        self.requiredPresses = requiredPresses
        self.requiredRareEvents = requiredRareEvents
        self.requiredLegendaryEvents = requiredLegendaryEvents
        self.requiredCollectible = requiredCollectible
        self.requiredCollectibleCount = requiredCollectibleCount
        self.requiresChaosMode = requiresChaosMode
    }

    /// Evaluates whether this achievement should unlock given current progress.
    func shouldUnlock(progress: UserProgress) -> Bool {
        if let requiredPresses, progress.totalPresses < requiredPresses { return false }
        if let requiredRareEvents, progress.rareEventsFound < requiredRareEvents { return false }
        if let requiredLegendaryEvents, progress.legendaryEventsFound < requiredLegendaryEvents { return false }
        if requiresChaosMode, !progress.chaosModeUnlocked { return false }
        if let type = requiredCollectible, let count = requiredCollectibleCount {
            guard (progress.collection[type] ?? 0) >= count else { return false }
        }
        return true
    }
}
