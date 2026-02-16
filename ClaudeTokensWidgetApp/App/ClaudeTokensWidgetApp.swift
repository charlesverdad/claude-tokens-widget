import SwiftUI

@main
struct ClaudeTokensWidgetApp: App {
    @StateObject private var authManager = ClaudeAuthManager()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(authManager)
        }
    }
}
