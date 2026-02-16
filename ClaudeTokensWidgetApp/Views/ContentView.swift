import SwiftUI

struct ContentView: View {
    @EnvironmentObject private var authManager: ClaudeAuthManager
    @StateObject private var viewModel = DashboardViewModel()

    var body: some View {
        NavigationStack {
            Group {
                if authManager.isAuthenticated {
                    dashboard
                } else {
                    onboarding
                }
            }
            .padding()
            .navigationTitle("Claude Token Usage")
        }
        .frame(minWidth: 520, minHeight: 420)
        .onAppear {
            authManager.restoreSession()
            viewModel.loadCached()
        }
    }

    private var onboarding: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Monitor your Claude Code token usage from your desktop widget.")
                .font(.title3)
            Text("We'll use secure web sign-in and store your session in macOS Keychain.")
                .foregroundStyle(.secondary)

            Button("Connect Claude Account") {
                authManager.signIn()
            }
            .buttonStyle(.borderedProminent)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
    }

    private var dashboard: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Button(viewModel.isRefreshing ? "Refreshing..." : "Refresh") {
                    viewModel.refresh()
                }
                .disabled(viewModel.isRefreshing)

                Button("Sign out") {
                    authManager.signOut()
                    viewModel.signOutCleanup()
                }

                Spacer()

                Text("Last update: \(viewModel.snapshot.fetchedAt.formatted(date: .abbreviated, time: .shortened))")
                    .foregroundStyle(.secondary)
                    .font(.footnote)
            }

            UsageMetricCard(metric: viewModel.snapshot.session)
            UsageMetricCard(metric: viewModel.snapshot.weekly)

            if let sonnet = viewModel.snapshot.sonnet,
               sonnet.percentageUsed != nil || sonnet.resetDescription != nil {
                UsageMetricCard(metric: sonnet)
            }

            if let errorMessage = viewModel.errorMessage {
                Text(errorMessage)
                    .foregroundStyle(.red)
            }
        }
    }
}
