import Foundation

/// Mini-game types launched by special events.
enum MiniGameType: String, Codable, CaseIterable, Identifiable {
    case tapFast
    case catchObject
    case memory
    case reactionTest
    case findHiddenButton
    case avoidObstacles

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .tapFast: return "Tap Fast!"
        case .catchObject: return "Catch It!"
        case .memory: return "Memory Match"
        case .reactionTest: return "Reaction Test"
        case .findHiddenButton: return "Find the Button"
        case .avoidObstacles: return "Dodge!"
        }
    }

    var icon: String {
        switch self {
        case .tapFast: return "hand.tap"
        case .catchObject: return "target"
        case .memory: return "brain"
        case .reactionTest: return "bolt"
        case .findHiddenButton: return "magnifyingglass"
        case .avoidObstacles: return "figure.run"
        }
    }

    /// Maximum duration in seconds.
    var maxDuration: TimeInterval { 15 }
}
