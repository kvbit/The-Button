import SwiftUI

/// Statistics dashboard screen.
struct StatisticsView: View {
    @ObservedObject var viewModel: StatisticsViewModel
    @EnvironmentObject private var appState: AppState

    var body: some View {
        NavigationStack {
            List {
                Section("Overview") {
                    StatRow(label: "Total Presses", value: "\(viewModel.statistics.totalPresses)")
                    StatRow(label: "Unique Events Found", value: "\(viewModel.statistics.uniqueEventsFound)")
                    StatRow(label: "Luck Score", value: String(format: "%.1f%%", viewModel.statistics.luckScore))
                    StatRow(label: "Collection", value: String(format: "%.1f%%", viewModel.statistics.collectionPercentage))
                }

                Section("Rarity") {
                    if let mostCommon = viewModel.statistics.mostCommonRarity {
                        StatRow(label: "Most Common", value: mostCommon.displayName)
                    }
                    StatRow(label: "Rare Events", value: "\(viewModel.statistics.rareEventsFound)")
                    StatRow(label: "Legendary Events", value: "\(viewModel.statistics.legendaryCount)")
                    StatRow(label: "Impossible Events", value: "\(viewModel.statistics.impossibleCount)")
                }

                Section("Sessions") {
                    StatRow(label: "Longest Session", value: "\(viewModel.statistics.longestSession) presses")
                }

                Section("Achievements") {
                    StatRow(
                        label: "Unlocked",
                        value: "\(viewModel.statistics.unlockedAchievements) / \(viewModel.statistics.totalAchievements)"
                    )
                }
            }
            .navigationTitle("Statistics")
            .onAppear { viewModel.refresh(from: appState.progress) }
        }
    }
}

struct StatRow: View {
    let label: String
    let value: String

    var body: some View {
        HStack {
            Text(label)
            Spacer()
            Text(value)
                .foregroundStyle(.secondary)
                .monospacedDigit()
        }
    }
}
