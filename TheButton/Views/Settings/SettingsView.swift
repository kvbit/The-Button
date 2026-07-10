import SwiftUI

/// App settings and credits screen.
struct SettingsView: View {
    @ObservedObject var viewModel: SettingsViewModel
    @EnvironmentObject private var appState: AppState

    var body: some View {
        NavigationStack {
            List {
                Section("Appearance") {
                    Toggle("Dark Mode", isOn: Binding(
                        get: { viewModel.settings.darkModeEnabled },
                        set: { _ in viewModel.toggleDarkMode() }
                    ))
                }

                Section("Audio & Haptics") {
                    Toggle("Music", isOn: Binding(
                        get: { viewModel.settings.musicEnabled },
                        set: { _ in viewModel.toggleMusic() }
                    ))
                    Toggle("Sound Effects", isOn: Binding(
                        get: { viewModel.settings.soundEnabled },
                        set: { _ in viewModel.toggleSound() }
                    ))
                    Toggle("Haptics", isOn: Binding(
                        get: { viewModel.settings.hapticsEnabled },
                        set: { _ in viewModel.toggleHaptics() }
                    ))
                }

                Section("Progress") {
                    Button("Reset Progress", role: .destructive) {
                        viewModel.showResetConfirmation = true
                    }
                }

                Section("About") {
                    HStack {
                        Text("Version")
                        Spacer()
                        Text("1.0.0")
                            .foregroundStyle(.secondary)
                    }
                    NavigationLink("Credits") {
                        CreditsView()
                    }
                }

                Section("Chaos Mode") {
                    HStack {
                        Text("Status")
                        Spacer()
                        Text(appState.progress.chaosModeUnlocked ? "Unlocked" : "Locked (1000 presses)")
                            .foregroundStyle(appState.progress.chaosModeUnlocked ? .green : .secondary)
                    }
                    if appState.progress.chaosModeUnlocked {
                        Toggle("Active", isOn: Binding(
                            get: { appState.progress.chaosModeActive },
                            set: { active in
                                appState.progress.chaosModeActive = active
                                if active {
                                    appState.chaosModeManager.activate()
                                } else {
                                    appState.chaosModeManager.deactivate()
                                }
                                appState.save()
                            }
                        ))
                    }
                }
            }
            .navigationTitle("Settings")
            .alert("Reset Progress?", isPresented: $viewModel.showResetConfirmation) {
                Button("Cancel", role: .cancel) {}
                Button("Reset", role: .destructive) {
                    viewModel.resetProgress()
                }
            } message: {
                Text("This will delete all progress, achievements, and collectibles. This cannot be undone.")
            }
        }
    }
}

struct CreditsView: View {
    var body: some View {
        List {
            Section {
                Text("The Button")
                    .font(.title2.bold())
                Text("A mystery box you can press forever.")
                    .foregroundStyle(.secondary)
            }

            Section("Made With") {
                Label("SwiftUI", systemImage: "swift")
                Label("Love", systemImage: "heart.fill")
                Label("Chaos", systemImage: "tornado")
                Label("Rubber Ducks", systemImage: "tortoise.fill")
            }

            Section("Thank You") {
                Text("To everyone brave enough to keep pressing.")
            }
        }
        .navigationTitle("Credits")
    }
}
