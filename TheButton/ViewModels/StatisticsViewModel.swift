import SwiftUI

@MainActor
final class StatisticsViewModel: ObservableObject {
    @Published var statistics: GameStatistics = GameStatistics.from(progress: .initial, totalAchievements: 100)

    private let statisticsService: StatisticsService
    private let achievementRegistry = AchievementRegistry.shared

    init(statisticsService: StatisticsService) {
        self.statisticsService = statisticsService
    }

    func refresh(from progress: UserProgress) {
        statistics = statisticsService.computeStatistics(from: progress)
    }
}
