import Foundation

/// Sound effect identifiers for the audio system.
enum SoundType: String, Codable, CaseIterable {
    case tap
    case explosion
    case win
    case lose
    case magic
    case achievement
    case coins
    case funny
    case duck
    case ghost
    case alien
    case boss
    case legendary
    case chaos
    case prank
    case error
    case portal
    case spin
    case mystery
    case laugh
    case freeze
    case sparkle
    case meme
    case none

    /// System sound fallback when custom assets are unavailable.
    var systemSoundID: UInt32 {
        switch self {
        case .tap: return 1104
        case .explosion: return 1025
        case .win: return 1025
        case .lose: return 1053
        case .magic: return 1106
        case .achievement: return 1025
        case .coins: return 1103
        case .funny: return 1054
        case .duck: return 1104
        case .ghost: return 1105
        case .alien: return 1106
        case .boss: return 1025
        case .legendary: return 1025
        case .chaos: return 1054
        case .prank: return 1053
        case .error: return 1053
        case .portal: return 1106
        case .spin: return 1104
        case .mystery: return 1105
        case .laugh: return 1054
        case .freeze: return 1105
        case .sparkle: return 1106
        case .meme: return 1054
        case .none: return 0
        }
    }
}
