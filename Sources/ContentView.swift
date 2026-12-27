import SwiftUI

struct ContentView: View {
    @EnvironmentObject private var vk: VKService
    @EnvironmentObject private var player: AudioPlayer

    var body: some View {
        Group {
            if vk.isSignedIn {
                MainTabView()
            } else {
                AuthView()
            }
        }
        .onAppear {
            vk.restoreSession()
        }
    }
}

private struct MainTabView: View {
    @EnvironmentObject private var player: AudioPlayer

    var body: some View {
        TabView {
            NavigationView {
                TrackListView()
            }
            .tabItem {
                Label("Треки", systemImage: "music.note.list")
            }

            NavigationView {
                PlayerView()
            }
            .tabItem {
                Label("Плеер", systemImage: "play.circle")
            }
        }
        .safeAreaInset(edge: .bottom) {
            if player.currentTrack != nil {
                MiniPlayerBar()
            }
        }
    }
}

private struct MiniPlayerBar: View {
    @EnvironmentObject private var player: AudioPlayer

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: "music.note")
                .foregroundColor(.blue)
                .frame(width: 28)

            VStack(alignment: .leading, spacing: 2) {
                Text(player.currentTrack?.title ?? "")
                    .font(.subheadline)
                    .lineLimit(1)
                Text(player.currentTrack?.artist ?? "")
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .lineLimit(1)
            }

            Spacer()

            Button {
                player.togglePlayPause()
            } label: {
                Image(systemName: player.isPlaying ? "pause.fill" : "play.fill")
                    .font(.title3)
            }
            .buttonStyle(.plain)

            Button {
                player.next()
            } label: {
                Image(systemName: "forward.fill")
                    .font(.title3)
            }
            .buttonStyle(.plain)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 10)
        .background(.ultraThinMaterial)
        .overlay(Divider(), alignment: .top)
    }
}
