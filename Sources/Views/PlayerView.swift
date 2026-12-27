import SwiftUI

struct PlayerView: View {
    @EnvironmentObject private var player: AudioPlayer
    @State private var isSeeking = false
    @State private var seekValue: Double = 0

    var body: some View {
        VStack(spacing: 20) {
            Spacer()

            ZStack {
                RoundedRectangle(cornerRadius: 24)
                    .fill(
                        LinearGradient(
                            colors: [Color.blue.opacity(0.7), Color.purple.opacity(0.6)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 260, height: 260)
                    .shadow(radius: 10)

                Image(systemName: "music.quarternote.3")
                    .font(.system(size: 90))
                    .foregroundColor(.white.opacity(0.9))
            }

            VStack(spacing: 6) {
                Text(player.currentTrack?.title ?? "Трек не выбран")
                    .font(.title2).bold()
                    .lineLimit(1)
                Text(player.currentTrack?.artist ?? "Выберите трек из списка")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .lineLimit(1)
            }
            .padding(.horizontal)

            VStack(spacing: 4) {
                Slider(
                    value: Binding(
                        get: { isSeeking ? seekValue : player.currentTime },
                        set: { newValue in
                            isSeeking = true
                            seekValue = newValue
                        }
                    ),
                    in: 0...max(player.duration, 1),
                    onEditingChanged: { editing in
                        if !editing {
                            player.seek(to: seekValue)
                            isSeeking = false
                        }
                    }
                )
                .disabled(player.currentTrack == nil)

                HStack {
                    Text(formatTime(isSeeking ? seekValue : player.currentTime))
                    Spacer()
                    Text(formatTime(player.duration))
                }
                .font(.caption)
                .foregroundColor(.secondary)
                .monospacedDigit()
            }
            .padding(.horizontal, 24)

            HStack(spacing: 40) {
                Button {
                    player.previous()
                } label: {
                    Image(systemName: "backward.fill")
                        .font(.title2)
                }
                .disabled(player.currentTrack == nil)

                Button {
                    player.togglePlayPause()
                } label: {
                    Image(systemName: player.isPlaying ? "pause.circle.fill" : "play.circle.fill")
                        .font(.system(size: 64))
                }
                .disabled(player.currentTrack == nil)

                Button {
                    player.next()
                } label: {
                    Image(systemName: "forward.fill")
                        .font(.title2)
                }
                .disabled(player.currentTrack == nil)
            }
            .foregroundColor(.primary)

            Spacer()
        }
        .padding()
        .navigationTitle("Плеер")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func formatTime(_ time: TimeInterval) -> String {
        guard time.isFinite && time >= 0 else { return "0:00" }
        let total = Int(time)
        return String(format: "%d:%02d", total / 60, total % 60)
    }
}
