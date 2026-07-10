import UIKit

/// Centralized haptic feedback manager.
@MainActor
final class HapticManager {
    private let light = UIImpactFeedbackGenerator(style: .light)
    private let medium = UIImpactFeedbackGenerator(style: .medium)
    private let heavy = UIImpactFeedbackGenerator(style: .heavy)
    private let notification = UINotificationFeedbackGenerator()
    private let selection = UISelectionFeedbackGenerator()

    func prepare() {
        light.prepare()
        medium.prepare()
        heavy.prepare()
    }

    func tap(enabled: Bool) {
        guard enabled else { return }
        light.impactOccurred()
    }

    func impact(_ style: UIImpactFeedbackGenerator.FeedbackStyle, enabled: Bool) {
        guard enabled else { return }
        switch style {
        case .light: light.impactOccurred()
        case .medium: medium.impactOccurred()
        case .heavy: heavy.impactOccurred()
        case .soft: light.impactOccurred()
        case .rigid: heavy.impactOccurred()
        @unknown default: medium.impactOccurred()
        }
    }

    func success(enabled: Bool) {
        guard enabled else { return }
        notification.notificationOccurred(.success)
    }

    func warning(enabled: Bool) {
        guard enabled else { return }
        notification.notificationOccurred(.warning)
    }

    func error(enabled: Bool) {
        guard enabled else { return }
        notification.notificationOccurred(.error)
    }

    func selectionChanged(enabled: Bool) {
        guard enabled else { return }
        selection.selectionChanged()
    }
}
