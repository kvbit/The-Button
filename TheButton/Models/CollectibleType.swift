import Foundation

/// Collectible types users can discover through events.
enum CollectibleType: String, Codable, CaseIterable, Identifiable {
    case rubberDuck
    case alien
    case button
    case cat
    case ghost
    case crown
    case goldenButton
    case pixel
    case mysteryBox
    case meme

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .rubberDuck: return "Rubber Ducks"
        case .alien: return "Aliens"
        case .button: return "Buttons"
        case .cat: return "Cats"
        case .ghost: return "Ghosts"
        case .crown: return "Crowns"
        case .goldenButton: return "Golden Buttons"
        case .pixel: return "Pixels"
        case .mysteryBox: return "Mystery Boxes"
        case .meme: return "Memes"
        }
    }

    var emoji: String {
        switch self {
        case .rubberDuck: return "🦆"
        case .alien: return "👽"
        case .button: return "🔘"
        case .cat: return "🐱"
        case .ghost: return "👻"
        case .crown: return "👑"
        case .goldenButton: return "✨"
        case .pixel: return "🟦"
        case .mysteryBox: return "📦"
        case .meme: return "😂"
        }
    }

    /// Total items needed to complete this collection tier.
    var maxCount: Int { 50 }
}
