import AVFoundation

final class AudioManager {
    static let shared = AudioManager()

    private var dicePlayer: AVAudioPlayer?
    private var savePlayer: AVAudioPlayer?

    private init() {
        configureSession()
        dicePlayer = makePlayer(name: "glitter", ext: "mp3")
        dicePlayer?.volume = 1.0

        savePlayer = makePlayer(name: "salvo", ext: "mp3")
        savePlayer?.volume = 1.0
    }

    private func configureSession() {
        do {
            try AVAudioSession.sharedInstance().setCategory(.ambient, mode: .default)
            try AVAudioSession.sharedInstance().setActive(true)
        } catch {
            print("Erro ao configurar sessão de áudio: \(error)")
        }
    }

    private func makePlayer(name: String, ext: String) -> AVAudioPlayer? {
        guard let url = Bundle.main.url(forResource: name, withExtension: ext) else {
            print("Áudio não encontrado: \(name).\(ext)")
            return nil
        }

        do {
            return try AVAudioPlayer(contentsOf: url)
        } catch {
            print("Erro ao carregar áudio \(name): \(error)")
            return nil
        }
    }

    func playDice() {
        guard let dicePlayer else { return }
        dicePlayer.currentTime = 0
        dicePlayer.play()
    }

    func playSave() {
        guard let savePlayer else { return }
        savePlayer.currentTime = 0
        savePlayer.play()
    }
}
