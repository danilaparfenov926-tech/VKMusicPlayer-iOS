import SwiftUI

@main
struct VKMusicPlayerApp: App {
    @StateObject private var player = AudioPlayer()
    @StateObject private var vk = VKService()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(player)
                .environmentObject(vk)
        }
    }
}
