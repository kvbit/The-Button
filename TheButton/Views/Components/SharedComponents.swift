import SwiftUI

/// Displays a stat pill on the home screen.
struct StatPillView: View {
    let label: String
    let value: String
    let icon: String

    private var accent: Color { AppTheme.statAccent(icon: icon) }

    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: icon)
                .font(.system(size: 16, weight: .bold))
                .foregroundStyle(.white)
                .frame(width: 36, height: 36)
                .background(
                    Circle()
                        .fill(accent.opacity(0.25))
                        .overlay(Circle().stroke(accent.opacity(0.5), lineWidth: 1))
                )

            Text(value)
                .font(.system(size: 26, weight: .heavy, design: .rounded))
                .foregroundStyle(.white)
                .monospacedDigit()
                .lineLimit(1)
                .minimumScaleFactor(0.6)

            Text(label)
                .font(.caption.weight(.medium))
                .foregroundStyle(AppTheme.textSecondary)
                .multilineTextAlignment(.center)
                .lineLimit(2)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 16)
        .padding(.horizontal, 10)
        .background(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .fill(AppTheme.cardGradient)
                .overlay(
                    RoundedRectangle(cornerRadius: 18, style: .continuous)
                        .stroke(
                            LinearGradient(
                                colors: [accent.opacity(0.5), accent.opacity(0.1)],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            ),
                            lineWidth: 1.5
                        )
                )
        )
        .shadow(color: accent.opacity(0.15), radius: 12, y: 6)
    }
}

/// Rarity badge for event cards.
struct RarityBadgeView: View {
    let rarity: EventRarity

    var body: some View {
        Text(rarity.displayName.uppercased())
            .font(.system(size: 12, weight: .heavy, design: .rounded))
            .tracking(1.5)
            .padding(.horizontal, 14)
            .padding(.vertical, 7)
            .background(AppTheme.rarityGradient(rarity), in: Capsule())
            .foregroundStyle(.white)
            .shadow(color: Color(rarity: rarity).opacity(0.4), radius: 8, y: 2)
    }
}

/// Event result card shown after each press.
struct EventResultCard: View {
    let event: ButtonEvent
    let onDismiss: () -> Void
    let onShare: () -> Void

    @State private var appeared = false
    @State private var emojiBounce = false

    var body: some View {
        VStack(spacing: 0) {
            Text(AppTheme.categoryEmoji(event.category))
                .font(.system(size: 52))
                .scaleEffect(emojiBounce ? 1.1 : 0.85)
                .padding(.bottom, 12)

            RarityBadgeView(rarity: event.rarity)
                .padding(.bottom, 14)

            Text(event.title)
                .font(.system(size: 26, weight: .black, design: .rounded))
                .foregroundStyle(.white)
                .multilineTextAlignment(.center)
                .padding(.bottom, 10)

            Text(event.description)
                .font(.body)
                .foregroundStyle(AppTheme.textSecondary)
                .multilineTextAlignment(.center)
                .lineSpacing(5)
                .padding(.bottom, event.collectibleReward == nil ? 24 : 16)

            if let collectible = event.collectibleReward {
                HStack(spacing: 8) {
                    Text(collectible.emoji)
                        .font(.title2)
                    Text("+\(collectible.displayName)")
                        .font(.subheadline.weight(.bold))
                        .foregroundStyle(AppTheme.gold)
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 10)
                .background(
                    Capsule()
                        .fill(AppTheme.gold.opacity(0.15))
                        .overlay(Capsule().stroke(AppTheme.gold.opacity(0.4), lineWidth: 1))
                )
                .padding(.bottom, 24)
            }

            HStack(spacing: 12) {
                Button(action: onShare) {
                    Label("Share", systemImage: "square.and.arrow.up")
                        .font(.body.weight(.bold))
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 15)
                }
                .buttonStyle(EventSecondaryButtonStyle())

                Button(action: onDismiss) {
                    Label("Continue", systemImage: "arrow.right.circle.fill")
                        .font(.body.weight(.bold))
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 15)
                }
                .buttonStyle(EventPrimaryButtonStyle())
            }
        }
        .padding(28)
        .frame(maxWidth: 350)
        .background(
            RoundedRectangle(cornerRadius: 28, style: .continuous)
                .fill(AppTheme.cardGradient)
                .overlay(
                    RoundedRectangle(cornerRadius: 28, style: .continuous)
                        .stroke(
                            AppTheme.rarityGradient(event.rarity),
                            lineWidth: 2
                        )
                )
                .shadow(color: Color(rarity: event.rarity).opacity(0.35), radius: 30, y: 16)
        )
        .contentShape(RoundedRectangle(cornerRadius: 28, style: .continuous))
        .padding(.horizontal, 24)
        .scaleEffect(appeared ? 1 : 0.85)
        .rotation3DEffect(.degrees(appeared ? 0 : 12), axis: (x: 1, y: 0, z: 0))
        .onAppear {
            withAnimation(AnimationPresets.springBounce) { appeared = true }
            withAnimation(.spring(response: 0.5, dampingFraction: 0.45).delay(0.15)) {
                emojiBounce = true
            }
        }
    }
}

private struct EventPrimaryButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .foregroundStyle(.white)
            .background(AppTheme.primaryCTA, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
            .scaleEffect(configuration.isPressed ? 0.96 : 1)
            .shadow(color: AppTheme.accent.opacity(0.45), radius: configuration.isPressed ? 4 : 12, y: 4)
            .contentShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
    }
}

private struct EventSecondaryButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .foregroundStyle(.white.opacity(0.9))
            .background(
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .fill(Color.white.opacity(configuration.isPressed ? 0.1 : 0.06))
                    .overlay(
                        RoundedRectangle(cornerRadius: 16, style: .continuous)
                            .stroke(Color.white.opacity(0.2), lineWidth: 1)
                    )
            )
            .scaleEffect(configuration.isPressed ? 0.96 : 1)
            .contentShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
    }
}

/// Achievement unlock toast notification.
struct AchievementToastView: View {
    let achievement: Achievement

    var body: some View {
        HStack(spacing: 14) {
            Text("🏆")
                .font(.title)
            VStack(alignment: .leading, spacing: 3) {
                Text("ACHIEVEMENT UNLOCKED")
                    .font(.caption2.weight(.heavy))
                    .tracking(1)
                    .foregroundStyle(AppTheme.gold)
                Text(achievement.title)
                    .font(.subheadline.weight(.bold))
                    .foregroundStyle(.white)
            }
            Spacer()
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .fill(AppTheme.cardGradient)
                .overlay(
                    RoundedRectangle(cornerRadius: 18, style: .continuous)
                        .stroke(
                            LinearGradient(colors: [AppTheme.gold, AppTheme.accentHot], startPoint: .leading, endPoint: .trailing),
                            lineWidth: 1.5
                        )
                )
        )
        .shadow(color: AppTheme.gold.opacity(0.25), radius: 16, y: 8)
        .padding(.horizontal, 20)
    }
}
