import SwiftUI

struct TrackListView: View {
    @EnvironmentObject private var vk: VKService
    @EnvironmentObject private var player: AudioPlayer

    var body: some View {
        List {
            if vk.isLoading {
                HStack {
                    Spacer()
                    ProgressView("Загрузка...")
                    Spacer()
                }
            }

            if vk.tracks.isEmpty && !vk.isLoading {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Нет треков")
                        .font(.headline)
                    Text("Нажмите «Обновить», чтобы загрузить демо-треки.")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                .padding(.vertical, 8)
            }

            ForEach(vk.tracks) { track in
                Button {
                    player.play(track, queue: vk.tracks)
                } label: {
                    HStack(spacing: 12) {
                        ZStack {
                            RoundedRectangle(cornerRadius: 8)
                                .fill(Color.blue.opacity(0.15))
                                .frame(width: 44, height: 44)
                            Image(systemName: player.currentTrack?.id == track.id && player.isPlaying ? "speaker.wave.2.fill" : "music.note")
                                .foregroundColor(.blue)
                        }

                        VStack(alignment: .leading, spacing: 4) {
                            Text(track.title)
                                .font(.body)
                                .foregroundColor(.primary)
                                .lineLimit(1)
                            Text(track.artist)
                                .font(.caption)
                                .foregroundColor(.secondary)
                                .lineLimit(1)
                        }

                        Spacer()

                        Text(track.durationFormatted)
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    .padding(.vertical, 2)
                }
                .buttonStyle(.plain)
            }
        }
        .listStyle(.insetGrouped)
        .navigationTitle("Моя музыка")
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                Button("Выйти") {
                    player.pause()
                    vk.signOut()
                }
            }
            ToolbarItem(placement: .navigationBarTrailing) {
                Button {
                    vk.fetchAudio()
                } label: {
                    Image(systemName: "arrow.clockwise")
                }
                .accessibilityLabel("Обновить")
            }
        }
    }
}
