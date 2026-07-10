import Foundation

/// Utility helpers for random selection and formatting.
enum AppUtilities {
    /// Picks a random element avoiding recent selections.
    static func randomElement<T: Identifiable>(
        from items: [T],
        avoiding recentIDs: [String],
        idKeyPath: KeyPath<T, String>
    ) -> T? where T.ID == String {
        let recent = Set(recentIDs.suffix(5))
        let filtered = items.filter { !recent.contains($0[keyPath: idKeyPath]) }
        return (filtered.isEmpty ? items : filtered).randomElement()
    }

    static func formatCount(_ count: Int) -> String {
        if count >= 1_000_000 { return String(format: "%.1fM", Double(count) / 1_000_000) }
        if count >= 1_000 { return String(format: "%.1fK", Double(count) / 1_000) }
        return "\(count)"
    }
}
