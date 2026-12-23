import AVFoundation

/// Plays the recorded sounds. The page only says which one and how loud; the phone itself does the playing.
///
/// Files are named "boom_1.wav", "boom_2.wav" …: the part before the underscore is the name, and each time a random take is used.
final class SoundPlayer: @unchecked Sendable {
    private let queue = DispatchQueue(label: "duotree.sound", qos: .userInteractive)

    // Everything below is accessed only on the queue.
    private var takes: [String: [URL]] = [:]
    private var players: [URL: [AVAudioPlayer]] = [:]
    private var lastTake: [String: URL] = [:]
    private var music: AVAudioPlayer?
    private var isMusicOn = false
    private var isActive = false

    /// The same take may overlap itself this many times (a run of fireworks) before the oldest one is reused.
    private let voicesPerTake = 3

    init() {
        queue.async { self.load() }
    }

    private func load() {
        let urls = ["wav", "m4a"].flatMap { type in
            (Bundle.main.urls(forResourcesWithExtension: type, subdirectory: nil) ?? [])
                + (Bundle.main.urls(forResourcesWithExtension: type, subdirectory: "Sounds") ?? [])
        }
        for url in urls {
            let file = url.deletingPathExtension().lastPathComponent
            if file == "music" {
                music = try? AVAudioPlayer(contentsOf: url)
                music?.numberOfLoops = -1
                music?.volume = 0.8
                music?.prepareToPlay()
            } else {
                let name = file.components(separatedBy: "_")[0]
                takes[name, default: []].append(url)
                // One player per take is made ready now, so the first explosion is not late.
                if let player = makePlayer(url) { players[url] = [player] }
            }
        }
    }

    private func makePlayer(_ url: URL) -> AVAudioPlayer? {
        let player = try? AVAudioPlayer(contentsOf: url)
        player?.prepareToPlay()
        return player
    }

    /// Call when the app comes to the front or leaves it.
    func setActive(_ active: Bool) {
        queue.async {
            self.isActive = active
            if active {
                // "playback" is heard even when the phone is set to silent; "mix" leaves the viewer's own music running.
                let session = AVAudioSession.sharedInstance()
                try? session.setCategory(.playback, mode: .default, options: [.mixWithOthers])
                try? session.setActive(true)
                if self.isMusicOn { self.music?.play() }
            } else {
                self.music?.pause()
                self.players.values.joined().forEach { $0.stop() }
            }
        }
    }

    func play(_ name: String, volume: Float) {
        queue.async {
            guard self.isActive, let urls = self.takes[name], !urls.isEmpty else { return }
            // Not the same take twice in a row.
            let choices = urls.count > 1 ? urls.filter { $0 != self.lastTake[name] } : urls
            guard let url = choices.randomElement() else { return }
            self.lastTake[name] = url

            var voices = self.players[url] ?? []
            let player: AVAudioPlayer
            if let free = voices.first(where: { !$0.isPlaying }) {
                player = free
            } else if voices.count < self.voicesPerTake, let new = self.makePlayer(url) {
                voices.append(new)
                self.players[url] = voices
                player = new
            } else if let oldest = voices.max(by: { $0.currentTime < $1.currentTime }) {
                player = oldest
            } else {
                return
            }
            player.currentTime = 0
            player.volume = min(max(volume, 0), 1)
            player.play()
        }
    }

    /// The music box always starts from the beginning, in step with the lights on the page.
    func setMusic(_ on: Bool) {
        queue.async {
            self.isMusicOn = on
            guard let music = self.music else { return }
            if on {
                music.currentTime = 0
                if self.isActive { music.play() }
            } else {
                music.pause()
            }
        }
    }
}
