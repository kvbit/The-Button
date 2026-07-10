import SwiftUI

/// Main application entry point for The Button.
@main
struct TheButtonApp: App {
    @StateObject private var appState = AppState()

    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(appState)
                .preferredColorScheme(appState.settings.darkModeEnabled ? .dark : .light)
        }
    }
}

/// Global application state container injected via environment.
@MainActor
final class AppState: ObservableObject {
    @Published var settings: AppSettings
    @Published var progress: UserProgress

    let persistence: PersistenceService
    let eventEngine: EventEngine
    let achievementService: AchievementService
    let statisticsService: StatisticsService
    let audioManager: AudioManager
    let hapticManager: HapticManager
    let chaosModeManager: ChaosModeManager

    init(
        persistence: PersistenceService = PersistenceService(),
        eventEngine: EventEngine? = nil,
        achievementService: AchievementService? = nil,
        statisticsService: StatisticsService? = nil,
        audioManager: AudioManager? = nil,
        hapticManager: HapticManager? = nil,
        chaosModeManager: ChaosModeManager? = nil
    ) {
        self.persistence = persistence
        self.settings = persistence.loadSettings()
        self.progress = persistence.loadProgress()

        let engine = eventEngine ?? EventEngine()
        self.eventEngine = engine
        self.achievementService = achievementService ?? AchievementService()
        self.statisticsService = statisticsService ?? StatisticsService()
        self.audioManager = audioManager ?? AudioManager()
        self.hapticManager = hapticManager ?? HapticManager()
        self.chaosModeManager = chaosModeManager ?? ChaosModeManager()

        self.achievementService.configure(progress: &self.progress)
    }

    func save() {
        persistence.saveProgress(progress)
        persistence.saveSettings(settings)
    }
}
