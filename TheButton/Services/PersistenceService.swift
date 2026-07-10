import Foundation

/// Keys used for UserDefaults persistence.
enum StorageKey {
    static let progress = "the_button_user_progress"
    static let settings = "the_button_app_settings"
}

/// Handles encoding/decoding of all persistent app data.
final class PersistenceService {
    private let defaults: UserDefaults
    private let encoder = JSONEncoder()
    private let decoder = JSONDecoder()

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
        encoder.dateEncodingStrategy = .iso8601
        decoder.dateDecodingStrategy = .iso8601
    }

    func loadProgress() -> UserProgress {
        guard let data = defaults.data(forKey: StorageKey.progress),
              let progress = try? decoder.decode(UserProgress.self, from: data) else {
            return .initial
        }
        return progress
    }

    func saveProgress(_ progress: UserProgress) {
        guard let data = try? encoder.encode(progress) else { return }
        defaults.set(data, forKey: StorageKey.progress)
    }

    func loadSettings() -> AppSettings {
        guard let data = defaults.data(forKey: StorageKey.settings),
              let settings = try? decoder.decode(AppSettings.self, from: data) else {
            return .default
        }
        return settings
    }

    func saveSettings(_ settings: AppSettings) {
        guard let data = try? encoder.encode(settings) else { return }
        defaults.set(data, forKey: StorageKey.settings)
    }

    func resetAll() {
        defaults.removeObject(forKey: StorageKey.progress)
        defaults.removeObject(forKey: StorageKey.settings)
    }
}
