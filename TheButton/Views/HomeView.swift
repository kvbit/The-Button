import SwiftUI

/// Main home screen with the giant button and live stats.
struct HomeView: View {
    @ObservedObject var viewModel: HomeViewModel
    @EnvironmentObject private var appState: AppState

    var body: some View {
        ZStack {
            background
            AmbientBackgroundView()
            buttonGlow

            if appState.chaosModeManager.isActive {
                chaosOverlay
            }

            mainContent
                .blur(radius: viewModel.showEventCard ? 10 : 0)
                .opacity(viewModel.showEventCard ? 0.25 : 1)
                .animation(.easeOut(duration: 0.25), value: viewModel.showEventCard)
                .offset(appState.chaosModeManager.uiOffset)
                .rotationEffect(.degrees(appState.chaosModeManager.rotationAngle))
                .rotation3DEffect(
                    .degrees(viewModel.isFlipped ? 180 : 0),
                    axis: (x: 0, y: 0, z: 1)
                )

            if viewModel.showEffect, !viewModel.showEventCard, let event = viewModel.currentEvent {
                EventEffectView(animationType: event.animation, isActive: true)
            }

            if let miniGame = viewModel.activeMiniGame {
                MiniGameContainerView(gameType: miniGame) { won in
                    viewModel.dismissMiniGame(won: won)
                }
                .zIndex(101)
            }

            if let achievement = viewModel.newAchievements.first {
                VStack {
                    AchievementToastView(achievement: achievement)
                        .transition(.move(edge: .top).combined(with: .opacity))
                    Spacer()
                }
                .padding(.top, 60)
                .zIndex(102)
                .onAppear {
                    DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
                        viewModel.newAchievements.removeFirst()
                    }
                }
            }
        }
        .shake(triggers: viewModel.shakeTrigger)
    }

    private var mainContent: some View {
        VStack(spacing: 0) {
            header
            Spacer(minLength: 8)
            buttonSection
            Spacer(minLength: 8)
            statsGrid
        }
        .padding(.horizontal, 20)
        .padding(.top, 4)
        .padding(.bottom, 12)
    }

    private var background: some View {
        LinearGradient(
            colors: [
                Color(red: 0.04, green: 0.03, blue: 0.09),
                Color(red: 0.08, green: 0.04, blue: 0.12),
                Color(red: 0.05, green: 0.03, blue: 0.08)
            ],
            startPoint: .top,
            endPoint: .bottom
        )
        .ignoresSafeArea()
    }

    private var buttonGlow: some View {
        RadialGradient(
            colors: [
                viewModel.buttonColor.opacity(0.5),
                viewModel.buttonColor.opacity(0.15),
                .clear
            ],
            center: .center,
            startRadius: 30,
            endRadius: 260
        )
        .frame(height: 440)
        .allowsHitTesting(false)
    }

    private var chaosOverlay: some View {
        ZStack {
            ForEach(appState.chaosModeManager.floatingEmojis) { item in
                Text(item.emoji)
                    .font(.title)
                    .position(item.position)
            }
        }
        .allowsHitTesting(false)
    }

    private var header: some View {
        VStack(spacing: 8) {
            Text("THE BUTTON")
                .font(.system(size: 34, weight: .black, design: .rounded))
                .tracking(2)
                .foregroundStyle(AppTheme.titleGradient)
                .shadow(color: AppTheme.accent.opacity(0.35), radius: 12, y: 4)

            Text("You never know what's next.")
                .font(.subheadline.weight(.medium))
                .italic()
                .foregroundStyle(AppTheme.textSecondary)

            if appState.progress.chaosModeActive {
                HStack(spacing: 6) {
                    Text("🌪️")
                    Text("CHAOS MODE")
                        .font(.caption.weight(.heavy))
                        .tracking(1)
                }
                .foregroundStyle(.white)
                .padding(.horizontal, 14)
                .padding(.vertical, 6)
                .background(
                    Capsule()
                        .fill(
                            LinearGradient(
                                colors: [AppTheme.accentHot, AppTheme.accent],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                )
                .shadow(color: AppTheme.accent.opacity(0.4), radius: 10, y: 4)
                .padding(.top, 6)
            }
        }
        .padding(.top, 8)
    }

    private var buttonSection: some View {
        Group {
            if viewModel.isButtonVisible {
                GiantButtonView(
                    title: "The Button",
                    isEnabled: viewModel.activeMiniGame == nil && !viewModel.showEventCard,
                    buttonColor: viewModel.buttonColor,
                    scale: viewModel.buttonScale,
                    rotation: viewModel.buttonRotation,
                    offset: viewModel.buttonOffset,
                    onPress: { viewModel.handleButtonPress() }
                )
            } else {
                Text("❓")
                    .font(.system(size: 64))
                    .symbolEffect(.bounce, options: .repeating)
            }
        }
    }

    private var statsGrid: some View {
        LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 14) {
            StatPillView(
                label: "Total Presses",
                value: "\(appState.progress.totalPresses)",
                icon: "hand.tap.fill"
            )
            StatPillView(
                label: "Rare Events",
                value: "\(appState.progress.rareEventsFound)",
                icon: "sparkles"
            )
            StatPillView(
                label: "Achievements",
                value: "\(appState.progress.unlockedAchievementIDs.count)",
                icon: "trophy.fill"
            )
            StatPillView(
                label: "Luck",
                value: String(format: "%.0f%%", appState.progress.luckScore),
                icon: "dice.fill"
            )
        }
    }
}
