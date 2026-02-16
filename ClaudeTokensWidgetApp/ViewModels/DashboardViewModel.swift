import Foundation

@MainActor
final class DashboardViewModel: ObservableObject {
    @Published var snapshot: UsageSnapshot = .empty
    @Published var errorMessage: String?
    @Published var isRefreshing = false

    private let repository = UsageRepository()

    func loadCached() {
        Task {
            snapshot = await repository.cachedSnapshot()
        }
    }

    func refresh() {
        isRefreshing = true
        errorMessage = nil

        Task {
            do {
                snapshot = try await repository.refresh()
            } catch {
                errorMessage = "Couldn't refresh usage right now. Please sign in again or try later."
            }
            isRefreshing = false
        }
    }

    func signOutCleanup() {
        Task {
            await repository.clear()
            snapshot = .empty
        }
    }
}
