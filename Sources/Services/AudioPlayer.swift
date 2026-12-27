import AVFoundation
import Combine
import Foundation

final class AudioPlayer: ObservableObject {
    @Published var currentTrack: Track?
    @Published var isPlaying: Bool = false
    @Published var currentTime: TimeInterval = 0
    @Published var duration: TimeInterval = 0
    @Published var queue: [Track] = []

    private var player: AVPlayer?
    private var timeObserver: Any?
    private var endObserver: Any?

    init() {
        configureAudioSession()
    }

    deinit {
        removeObservers()
    }

    func play(_ track: Track, queue: [Track]? = nil) {
        if let queue {
            self.queue = queue
        } else if self.queue.isEmpty {
            self.queue = [track]
        }

        if currentTrack?.id == track.id, let player {
            player.play()
            isPlaying = true
            return
        }

        guard let url = track.url else { return }

        removeObservers()
        let item = AVPlayerItem(url: url)
        let newPlayer = AVPlayer(playerItem: item)
        player = newPlayer
        currentTrack = track
        duration = track.duration

        let interval = CMTime(seconds: 0.5, preferredTimescale: 600)
        timeObserver = newPlayer.addPeriodicTimeObserver(forInterval: interval, queue: .main) { [weak self] time in
            guard let self else { return }
            self.currentTime = time.seconds.isFinite ? time.seconds : 0
            if let itemDuration = self.player?.currentItem?.duration.seconds, itemDuration.isFinite {
                self.duration = itemDuration
            }
        }

        endObserver = NotificationCenter.default.addObserver(
            forName: .AVPlayerItemDidPlayToEndTime,
            object: item,
            queue: .main
        ) { [weak self] _ in
            self?.next()
        }

        newPlayer.play()
        isPlaying = true
    }

    func togglePlayPause() {
        guard let player else { return }
        if isPlaying {
            player.pause()
            isPlaying = false
        } else {
            player.play()
            isPlaying = true
        }
    }

    func pause() {
        player?.pause()
        isPlaying = false
    }

    func seek(to time: TimeInterval) {
        let cmTime = CMTime(seconds: max(0, time), preferredTimescale: 600)
        player?.seek(to: cmTime)
        currentTime = time
    }

    func next() {
        guard let currentTrack, let index = queue.firstIndex(of: currentTrack) else { return }
        let nextIndex = queue.index(after: index)
        if nextIndex < queue.endIndex {
            play(queue[nextIndex], queue: queue)
        } else {
            pause()
            seek(to: 0)
        }
    }

    func previous() {
        if currentTime > 3 {
            seek(to: 0)
            return
        }
        guard let currentTrack, let index = queue.firstIndex(of: currentTrack) else { return }
        let prevIndex = queue.index(before: index)
        if prevIndex >= queue.startIndex {
            play(queue[prevIndex], queue: queue)
        } else {
            seek(to: 0)
        }
    }

    private func configureAudioSession() {
        do {
            let session = AVAudioSession.sharedInstance()
            try session.setCategory(.playback, mode: .default, options: [])
            try session.setActive(true)
        } catch {
            print("Audio session error: \(error)")
        }
    }

    private func removeObservers() {
        if let timeObserver, let player {
            player.removeTimeObserver(timeObserver)
            self.timeObserver = nil
        }
        if let endObserver {
            NotificationCenter.default.removeObserver(endObserver)
            self.endObserver = nil
        }
    }
}
