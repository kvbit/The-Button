import SwiftUI

/// Root navigation container with tab-based sections.
struct RootView: View {
    @EnvironmentObject private var appState: AppState
    @StateObject private var homeViewModel: HomeViewModel
    @StateObject private var settingsViewModel: SettingsViewModel
    @StateObject private var collectionViewModel = CollectionViewModel()
    @StateObject private var statisticsViewModel: StatisticsViewModel

    init() {
        let persistence = PersistenceService()
        let engine = EventEngine()
        let achievementService = AchievementService()
        let statsService = StatisticsService()

        _homeViewModel = StateObject(wrappedValue: HomeViewModel(
            eventEngine: engine,
            achievementService: achievementService
        ))
        _settingsViewModel = StateObject(wrappedValue: SettingsViewModel(
            persistence: persistence,
            settings: .default
        ))
        _statisticsViewModel = StateObject(wrappedValue: StatisticsViewModel(
            statisticsService: statsService
        ))
    }

    var body: some View {
        TabView {
            HomeView(viewModel: homeViewModel)
                .tabItem {
                    Label("Button", systemImage: "button.programmable")
                }

            CollectionView(viewModel: collectionViewModel)
                .tabItem {
                    Label("Collection", systemImage: "square.grid.2x2")
                }

            AchievementsView()
                .tabItem {
                    Label("Achievements", systemImage: "trophy")
                }

            StatisticsView(viewModel: statisticsViewModel)
                .tabItem {
                    Label("Stats", systemImage: "chart.bar")
                }

            SettingsView(viewModel: settingsViewModel)
                .tabItem {
                    Label("Settings", systemImage: "gearshape")
                }
        }
        .tint(AppTheme.accent)
        .overlay {
            if homeViewModel.showEventCard, let event = homeViewModel.currentEvent {
                EventModalOverlay(
                    event: event,
                    onContinue: { homeViewModel.dismissEventCard() },
                    onShare: { homeViewModel.shareCurrentEvent() }
                )
                .zIndex(999)
            }
        }
        .animation(AnimationPresets.springSnappy, value: homeViewModel.showEventCard)
        .onAppear {
            homeViewModel.configure(appState: appState)
            settingsViewModel.configure(appState: appState)
            collectionViewModel.update(from: appState.progress)
            statisticsViewModel.refresh(from: appState.progress)
        }
        .onChange(of: appState.progress.totalPresses) { _, _ in
            collectionViewModel.update(from: appState.progress)
            statisticsViewModel.refresh(from: appState.progress)
        }
    }
}
