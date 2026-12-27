import Foundation

struct Track: Identifiable, Codable, Equatable {
    let id: String
    let title: String
    let artist: String
    let duration: TimeInterval
    let url: URL?
    let coverURL: URL?

    var durationFormatted: String {
        let total = Int(duration)
        let minutes = total / 60
        let seconds = total % 60
        return String(format: "%d:%02d", minutes, seconds)
    }

    static let demoTracks: [Track] = [
        Track(
            id: "demo-1",
            title: "SoundHelix Song 1",
            artist: "T. Schürger",
            duration: 372,
            url: URL(string: "https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3"),
            coverURL: nil
        ),
        Track(
            id: "demo-2",
            title: "SoundHelix Song 2",
            artist: "T. Schürger",
            duration: 425,
            url: URL(string: "https://www.soundhelix.com/examples/mp3/SoundHelix-Song-2.mp3"),
            coverURL: nil
        ),
        Track(
            id: "demo-3",
            title: "SoundHelix Song 3",
            artist: "T. Schürger",
            duration: 322,
            url: URL(string: "https://www.soundhelix.com/examples/mp3/SoundHelix-Song-3.mp3"),
            coverURL: nil
        )
    ]
}
