import Foundation

/// User-configurable app settings persisted via UserDefaults.
struct AppSettings: Codable, Equatable {
    var darkModeEnabled: Bool
    var musicEnabled: Bool
    var soundEnabled: Bool
    var hapticsEnabled: Bool

    static let `default` = AppSettings(
        darkModeEnabled: true,
        musicEnabled: true,
        soundEnabled: true,
        hapticsEnabled: true
    )
}
