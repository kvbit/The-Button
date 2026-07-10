import Foundation

/// Protocol for event selection strategies — enables testing and future extensions.
protocol EventSelecting {
    func selectEvent(for pressCount: Int, progress: UserProgress) -> ButtonEvent
}

/// Special milestone events triggered at specific press counts.
enum MilestoneEvent {
    case every10
    case every50
    case every100
    case every500
    case every1000

    static func milestone(for pressCount: Int) -> MilestoneEvent? {
        if pressCount % 1000 == 0 { return .every1000 }
        if pressCount % 500 == 0 { return .every500 }
        if pressCount % 100 == 0 { return .every100 }
        if pressCount % 50 == 0 { return .every50 }
        if pressCount % 10 == 0 { return .every10 }
        return nil
    }
}

/// Core event engine — selects random events with anti-repetition and milestone logic.
final class EventEngine: EventSelecting {
    private let registry: EventRegistry
    private var rng: any RandomNumberGenerator

    init(registry: EventRegistry = .shared, rng: any RandomNumberGenerator = SystemRandomNumberGenerator()) {
        self.registry = registry
        self.rng = rng
    }

    /// Selects the next event based on press count, progress, and anti-repetition rules.
    func selectEvent(for pressCount: Int, progress: UserProgress) -> ButtonEvent {
        let nextPress = pressCount + 1

        if let milestone = MilestoneEvent.milestone(for: nextPress) {
            if let milestoneEvent = registry.milestoneEvent(for: milestone) {
                return milestoneEvent
            }
        }

        let eligible = registry.eligibleEvents(for: progress)
        guard !eligible.isEmpty else {
            return registry.allEvents.randomElement() ?? registry.fallbackEvent
        }

        let filtered = filterRecentDuplicates(eligible, recentIDs: progress.recentEventIDs)
        let pool = filtered.isEmpty ? eligible : filtered

        if progress.chaosModeActive {
            return selectChaosWeighted(from: pool)
        }

        return selectWeightedRandom(from: pool, luck: progress.luckScore)
    }

    private func filterRecentDuplicates(_ events: [ButtonEvent], recentIDs: [String]) -> [ButtonEvent] {
        let recentSet = Set(recentIDs.suffix(5))
        let filtered = events.filter { !recentSet.contains($0.id) }
        return filtered
    }

    private func selectWeightedRandom(from events: [ButtonEvent], luck: Double) -> ButtonEvent {
        let weights: [(ButtonEvent, Double)] = events.map { event in
            var weight = event.rarity.weight
            if event.rarity == .legendary || event.rarity == .impossible {
                weight *= (1.0 + luck / 100.0)
            }
            if event.rarity == .common {
                weight *= max(0.5, 1.0 - luck / 200.0)
            }
            return (event, weight)
        }

        let total = weights.reduce(0) { $0 + $1.1 }
        var roll = Double.random(in: 0..<total, using: &rng)

        for (event, weight) in weights {
            roll -= weight
            if roll <= 0 { return event }
        }

        return weights.last?.0 ?? registry.fallbackEvent
    }

    private func selectChaosWeighted(from events: [ButtonEvent]) -> ButtonEvent {
        let chaosCategories: Set<EventCategory> = [.chaos, .visual, .pranks, .fakeSystem, .funny]
        let chaosEvents = events.filter { chaosCategories.contains($0.category) }
        let pool = chaosEvents.isEmpty ? events : chaosEvents
        return pool.randomElement(using: &rng) ?? registry.fallbackEvent
    }
}
