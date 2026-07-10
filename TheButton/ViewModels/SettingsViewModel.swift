import SwiftUI

@MainActor
final class SettingsViewModel: ObservableObject {
    @Published var settings: AppSettings
    @Published var showResetConfirmation = false

    private let persistence: PersistenceService
    private weak var appState: AppState?

    init(persistence: PersistenceService, settings: AppSettings) {
        self.persistence = persistence
        self.settings = settings
    }

    func configure(appState: AppState) {
        self.appState = appState
        self.settings = appState.settings
    }

    func toggleDarkMode() {
        settings.darkModeEnabled.toggle()
        save()
    }

    func toggleMusic() {
        settings.musicEnabled.toggle()
        save()
    }

    func toggleSound() {
        settings.soundEnabled.toggle()
        save()
    }

    func toggleHaptics() {
        settings.hapticsEnabled.toggle()
        save()
    }

    func resetProgress() {
        persistence.resetAll()
        appState?.progress = .initial
        appState?.settings = .default
        appState?.chaosModeManager.deactivate()
        settings = .default
        save()
    }

    private func save() {
        appState?.settings = settings
        persistence.saveSettings(settings)
    }
}
