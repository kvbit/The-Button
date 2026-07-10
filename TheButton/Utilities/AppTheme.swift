import SwiftUI

/// Shared design tokens — bold, playful, arcade-energy aesthetic.
enum AppTheme {
    static let accent = Color(red: 1.0, green: 0.18, blue: 0.38)
    static let accentHot = Color(red: 1.0, green: 0.45, blue: 0.12)
    static let violet = Color(red: 0.55, green: 0.28, blue: 1.0)
    static let cyan = Color(red: 0.2, green: 0.85, blue: 1.0)
    static let gold = Color(red: 1.0, green: 0.82, blue: 0.2)

    static let surface = Color(red: 0.11, green: 0.09, blue: 0.16)
    static let surfaceElevated = Color(red: 0.16, green: 0.12, blue: 0.22)
    static let border = Color.white.opacity(0.14)
    static let textSecondary = Color.white.opacity(0.72)

    static let titleGradient = LinearGradient(
        colors: [.white, accent, accentHot],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )

    static let buttonGradient = LinearGradient(
        colors: [
            Color(red: 1.0, green: 0.35, blue: 0.45),
            Color(red: 0.95, green: 0.12, blue: 0.35),
            Color(red: 0.75, green: 0.05, blue: 0.45)
        ],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )

    static let cardGradient = LinearGradient(
        colors: [
            Color(red: 0.20, green: 0.14, blue: 0.28),
            Color(red: 0.12, green: 0.10, blue: 0.18)
        ],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )

    static let primaryCTA = LinearGradient(
        colors: [accentHot, accent],
        startPoint: .leading,
        endPoint: .trailing
    )

    static func rarityGradient(_ rarity: EventRarity) -> LinearGradient {
        switch rarity {
        case .common:
            return LinearGradient(colors: [.gray, Color(white: 0.55)], startPoint: .top, endPoint: .bottom)
        case .rare:
            return LinearGradient(colors: [cyan, .blue], startPoint: .topLeading, endPoint: .bottomTrailing)
        case .epic:
            return LinearGradient(colors: [violet, .purple], startPoint: .topLeading, endPoint: .bottomTrailing)
        case .legendary:
            return LinearGradient(colors: [gold, accentHot], startPoint: .topLeading, endPoint: .bottomTrailing)
        case .impossible:
            return LinearGradient(colors: [accent, violet, cyan], startPoint: .topLeading, endPoint: .bottomTrailing)
        }
    }

    static func categoryEmoji(_ category: EventCategory) -> String {
        switch category {
        case .funny: return "😂"
        case .chaos: return "🌪️"
        case .visual: return "✨"
        case .audio: return "🔊"
        case .miniGames: return "🎮"
        case .achievements: return "🏆"
        case .pranks: return "🎭"
        case .fakeSystem: return "💻"
        case .mystery: return "🔮"
        case .collectibles: return "📦"
        case .secret: return "🤫"
        case .ultraRare: return "💎"
        case .legendary: return "👑"
        case .impossible: return "🌀"
        }
    }

    static func statAccent(icon: String) -> Color {
        switch icon {
        case "hand.tap.fill": return accent
        case "sparkles": return cyan
        case "trophy.fill": return gold
        case "dice.fill": return violet
        default: return accent
        }
    }
}
