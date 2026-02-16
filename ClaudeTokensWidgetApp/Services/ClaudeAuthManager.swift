import AuthenticationServices
import Foundation

@MainActor
final class ClaudeAuthManager: NSObject, ObservableObject {
    @Published var isAuthenticated = false

    private let sessionStore = ClaudeSessionStore()
    private var authSession: ASWebAuthenticationSession?

    func restoreSession() {
        if let cookie = try? sessionStore.load(), let cookie, !cookie.isEmpty {
            isAuthenticated = true
        }
    }

    func signIn() {
        let loginURL = URL(string: "https://claude.ai/login")!

        authSession = ASWebAuthenticationSession(url: loginURL, callbackURLScheme: "claudetokenswidget") { [weak self] callbackURL, error in
            guard let self else { return }

            if let _ = callbackURL, error == nil {
                // In a production integration, exchange callback data for a secure session artifact.
                // Placeholder while official Claude auth integration endpoint is unavailable.
                let placeholderSession = "authenticated-session-placeholder"
                try? self.sessionStore.save(sessionCookie: placeholderSession)
                self.isAuthenticated = true
            }
        }

        authSession?.prefersEphemeralWebBrowserSession = true
        authSession?.start()
    }

    func signOut() {
        sessionStore.clear()
        isAuthenticated = false
    }
}
