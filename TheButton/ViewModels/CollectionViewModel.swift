import SwiftUI

@MainActor
final class CollectionViewModel: ObservableObject {
    @Published var collection: [CollectibleType: Int] = [:]

    func update(from progress: UserProgress) {
        collection = progress.collection
    }

    var totalCollected: Int {
        collection.values.reduce(0, +)
    }

    var completionPercentage: Double {
        let max = CollectibleType.allCases.count * CollectibleType.rubberDuck.maxCount
        guard max > 0 else { return 0 }
        return min(100, Double(totalCollected) / Double(max) * 100)
    }

    func count(for type: CollectibleType) -> Int {
        collection[type] ?? 0
    }

    func progress(for type: CollectibleType) -> Double {
        Double(count(for: type)) / Double(type.maxCount)
    }
}
