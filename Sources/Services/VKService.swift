import Foundation
import Combine

/// VK API integration stub.
///
/// Official VK Audio API access is restricted for most third-party apps.
/// To connect real VK music you need:
/// 1. A VK app/token with audio permissions (or a user token obtained via a supported flow).
/// 2. An implementation that fetches tracks and resolves stream URLs.
/// 3. Compliance with VK Terms of Service and local laws.
///
/// This stub keeps the app buildable and provides a single place to plug in a real source.
final class VKService: ObservableObject {
    @Published var isSignedIn: Bool = false
    @Published var userName: String = ""
    @Published var tracks: [Track] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?

    private let tokenKey = "vk_access_token"

    var storedToken: String? {
        get { UserDefaults.standard.string(forKey: tokenKey) }
        set {
            if let newValue {
                UserDefaults.standard.set(newValue, forKey: tokenKey)
            } else {
                UserDefaults.standard.removeObject(forKey: tokenKey)
            }
        }
    }

    func restoreSession() {
        if let token = storedToken, !token.isEmpty {
            isSignedIn = true
            userName = "VK User"
            loadDemoTracks()
        }
    }

    func signIn(token: String) {
        let trimmed = token.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else {
            errorMessage = "Введите токен доступа VK."
            return
        }
        storedToken = trimmed
        isSignedIn = true
        userName = "VK User"
        errorMessage = nil
        loadDemoTracks()
    }

    func signOut() {
        storedToken = nil
        isSignedIn = false
        userName = ""
        tracks = []
        errorMessage = nil
    }

    func loadDemoTracks() {
        isLoading = true
        errorMessage = nil
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) { [weak self] in
            guard let self else { return }
            self.tracks = Track.demoTracks
            self.isLoading = false
        }
    }

    /// Placeholder for a real VK audio.fetch call.
    /// Replace with your own backend/proxy or an approved VK API integration.
    func fetchAudio() {
        guard isSignedIn else {
            errorMessage = "Сначала войдите в VK."
            return
        }
        loadDemoTracks()
    }
}
