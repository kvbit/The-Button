import SwiftUI
import UIKit

/// ViewModel for the home screen — orchestrates button presses and event flow.
@MainActor
final class HomeViewModel: ObservableObject {
    @Published var currentEvent: ButtonEvent?
    @Published var showEventCard = false
    @Published var showEffect = false
    @Published var activeMiniGame: MiniGameType?
    @Published var newAchievements: [Achievement] = []
    @Published var buttonColor: Color = .red
    @Published var buttonScale: CGFloat = 1.0
    @Published var buttonRotation: Double = 0
    @Published var buttonOffset: CGSize = .zero
    @Published var shakeTrigger = 0
    @Published var isFlipped = false
    @Published var isButtonVisible = true

    private let eventEngine: EventEngine
    private let achievementService: AchievementService
    private weak var appState: AppState?

    init(eventEngine: EventEngine, achievementService: AchievementService) {
        self.eventEngine = eventEngine
        self.achievementService = achievementService
    }

    func configure(appState: AppState) {
        self.appState = appState
    }

    var progress: UserProgress {
        appState?.progress ?? .initial
    }

    var settings: AppSettings {
        appState?.settings ?? .default
    }

    func handleButtonPress() {
        guard let appState else { return }
        guard activeMiniGame == nil else { return }

        appState.audioManager.playTap(settings: appState.settings)
        appState.hapticManager.tap(enabled: appState.settings.hapticsEnabled)

        let event = eventEngine.selectEvent(
            for: appState.progress.totalPresses,
            progress: appState.progress
        )

        appState.progress.recordEvent(event)
        currentEvent = event

        applyButtonAnimation(for: event)
        triggerEffect(for: event, appState: appState)

        let unlocked = appState.achievementService.checkAchievements(progress: &appState.progress)
        newAchievements = unlocked

        for _ in unlocked {
            appState.hapticManager.success(enabled: appState.settings.hapticsEnabled)
            appState.audioManager.play(.achievement, settings: appState.settings)
        }

        if event.animation == .chaosMode || appState.progress.chaosModeUnlocked && appState.progress.totalPresses % 1000 == 0 {
            appState.progress.chaosModeActive = true
            appState.chaosModeManager.activate()
        }

        appState.save()

        if let miniGame = event.miniGameType {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                self.activeMiniGame = miniGame
            }
        } else {
            showEventCard = true
        }
    }

    func dismissEventCard() {
        guard showEventCard else { return }

        let followUpID = currentEvent?.followUpEventID

        if let appState {
            appState.hapticManager.tap(enabled: appState.settings.hapticsEnabled)
        }

        withAnimation(AnimationPresets.springSnappy) {
            showEventCard = false
            showEffect = false
        }
        resetButtonState()
        currentEvent = nil

        if let followUpID,
           let followUp = EventRegistry.shared.event(byID: followUpID) {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.35) {
                self.currentEvent = followUp
                withAnimation(AnimationPresets.springBounce) {
                    self.showEventCard = true
                }
            }
        }
    }

    func shareCurrentEvent() {
        guard let event = currentEvent else { return }
        let activityVC = UIActivityViewController(
            activityItems: [event.shareMessage],
            applicationActivities: nil
        )
        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
           let rootVC = windowScene.windows.first?.rootViewController {
            rootVC.present(activityVC, animated: true)
        }
    }

    func dismissMiniGame(won: Bool) {
        activeMiniGame = nil
        if won, let appState {
            appState.hapticManager.success(enabled: appState.settings.hapticsEnabled)
            appState.audioManager.play(.win, settings: appState.settings)
        }
        showEventCard = true
    }

    func shareMessage() -> String {
        currentEvent?.shareMessage ?? "I'm playing The Button!"
    }

    private func applyButtonAnimation(for event: ButtonEvent) {
        switch event.animation {
        case .screenShake:
            shakeTrigger += 1
        case .buttonRunAway:
            withAnimation(AnimationPresets.springBounce) {
                buttonOffset = CGSize(width: CGFloat.random(in: -80...80), height: CGFloat.random(in: -40...40))
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                withAnimation { self.buttonOffset = .zero }
            }
        case .buttonDisappear:
            withAnimation { isButtonVisible = false }
            DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                withAnimation { self.isButtonVisible = true }
            }
        case .flipUpsideDown:
            withAnimation { isFlipped.toggle() }
        case .buttonColorChange:
            buttonColor = [Color.red, .blue, .green, .purple, .orange, .pink, .cyan].randomElement() ?? .red
        case .buttonLaugh:
            withAnimation(AnimationPresets.springBounce) { buttonScale = 1.15 }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                withAnimation { self.buttonScale = 1.0 }
            }
        case .rotationSpin, .gravityChange:
            withAnimation(AnimationPresets.spin) { buttonRotation += 360 }
        case .bounceScale, .springPop:
            withAnimation(AnimationPresets.springBounce) { buttonScale = 1.2 }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
                withAnimation { self.buttonScale = 1.0 }
            }
        default:
            break
        }
    }

    private func triggerEffect(for event: ButtonEvent, appState: AppState) {
        showEffect = true
        appState.audioManager.play(event.sound, settings: appState.settings)

        let impactStyle: UIImpactFeedbackGenerator.FeedbackStyle = event.rarity >= .legendary ? .heavy : .medium
        appState.hapticManager.impact(impactStyle, enabled: appState.settings.hapticsEnabled)

        DispatchQueue.main.asyncAfter(deadline: .now() + event.duration) {
            if self.activeMiniGame == nil {
                self.showEffect = false
            }
        }
    }

    private func resetButtonState() {
        buttonOffset = .zero
        buttonScale = 1.0
        isButtonVisible = true
    }
}
