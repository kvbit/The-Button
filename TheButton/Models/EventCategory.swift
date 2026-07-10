import Foundation

/// Categories grouping button events by theme and behavior.
enum EventCategory: String, Codable, CaseIterable, Identifiable {
    case funny
    case chaos
    case visual
    case audio
    case miniGames
    case achievements
    case pranks
    case fakeSystem
    case mystery
    case collectibles
    case secret
    case ultraRare
    case legendary
    case impossible

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .funny: return "Funny"
        case .chaos: return "Chaos"
        case .visual: return "Visual"
        case .audio: return "Audio"
        case .miniGames: return "Mini Games"
        case .achievements: return "Achievements"
        case .pranks: return "Pranks"
        case .fakeSystem: return "Fake System"
        case .mystery: return "Mystery"
        case .collectibles: return "Collectibles"
        case .secret: return "Secret"
        case .ultraRare: return "Ultra Rare"
        case .legendary: return "Legendary"
        case .impossible: return "Impossible"
        }
    }

    var icon: String {
        switch self {
        case .funny: return "face.smiling"
        case .chaos: return "tornado"
        case .visual: return "sparkles"
        case .audio: return "speaker.wave.3"
        case .miniGames: return "gamecontroller"
        case .achievements: return "trophy"
        case .pranks: return "theatermasks"
        case .fakeSystem: return "gear.badge.questionmark"
        case .mystery: return "questionmark.circle"
        case .collectibles: return "shippingbox"
        case .secret: return "lock"
        case .ultraRare: return "star.circle"
        case .legendary: return "crown"
        case .impossible: return "bolt.horizontal.circle"
        }
    }
}
