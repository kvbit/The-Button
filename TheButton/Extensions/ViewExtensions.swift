import SwiftUI

extension Color {
    static let buttonPrimary = AppTheme.accent
    static let buttonSecondary = AppTheme.accentHot

    init(rarity: EventRarity) {
        switch rarity {
        case .common: self = Color(white: 0.65)
        case .rare: self = AppTheme.cyan
        case .epic: self = AppTheme.violet
        case .legendary: self = AppTheme.gold
        case .impossible: self = AppTheme.accent
        }
    }
}

extension View {
    func cardStyle() -> some View {
        self
            .padding()
            .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))
    }
}

extension Double {
    func formattedPercent() -> String {
        String(format: "%.0f%%", self)
    }
}
