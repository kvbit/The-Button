import SwiftUI

/// Collection screen showing collectible progress.
struct CollectionView: View {
    @ObservedObject var viewModel: CollectionViewModel
    @EnvironmentObject private var appState: AppState

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 16) {
                    progressHeader

                    ForEach(CollectibleType.allCases) { type in
                        CollectibleRowView(
                            type: type,
                            count: viewModel.count(for: type),
                            progress: viewModel.progress(for: type)
                        )
                    }
                }
                .padding()
            }
            .navigationTitle("Collection")
            .onAppear { viewModel.update(from: appState.progress) }
        }
    }

    private var progressHeader: some View {
        VStack(spacing: 8) {
            Text("\(Int(viewModel.completionPercentage))% Complete")
                .font(.title2.bold())
            ProgressView(value: viewModel.completionPercentage, total: 100)
                .tint(.orange)
            Text("\(viewModel.totalCollected) items collected")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .padding()
        .frame(maxWidth: .infinity)
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))
    }
}

struct CollectibleRowView: View {
    let type: CollectibleType
    let count: Int
    let progress: Double

    var body: some View {
        HStack(spacing: 16) {
            Text(type.emoji)
                .font(.system(size: 36))

            VStack(alignment: .leading, spacing: 4) {
                Text(type.displayName)
                    .font(.headline)
                ProgressView(value: progress)
                    .tint(.blue)
                Text("\(count) / \(type.maxCount)")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
        .padding()
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 12))
    }
}
