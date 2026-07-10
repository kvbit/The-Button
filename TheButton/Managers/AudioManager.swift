import AVFoundation
import AudioToolbox
import Foundation

/// Manages sound effect playback with settings-aware muting.
@MainActor
final class AudioManager: ObservableObject {
    private var players: [SoundType: AVAudioPlayer] = [:]

    func play(_ sound: SoundType, settings: AppSettings) {
        guard settings.soundEnabled, sound != .none else { return }

        if let player = players[sound] {
            player.currentTime = 0
            player.play()
            return
        }

        if let url = Bundle.main.url(forResource: sound.rawValue, withExtension: "wav") {
            if let player = try? AVAudioPlayer(contentsOf: url) {
                player.prepareToPlay()
                players[sound] = player
                player.play()
                return
            }
        }

        AudioServicesPlaySystemSound(sound.systemSoundID)
    }

    func playTap(settings: AppSettings) {
        play(.tap, settings: settings)
    }
}
