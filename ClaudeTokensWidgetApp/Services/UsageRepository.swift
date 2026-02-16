import Foundation
import WidgetKit

actor UsageRepository {
    private let sessionStore = ClaudeSessionStore()
    private let client = ClaudeUsageClient()
    private let parser = ClaudeUsageParser()
    private let snapshotStore = SharedSnapshotStore()

    func refresh() async throws -> UsageSnapshot {
        guard let cookie = try sessionStore.load(), !cookie.isEmpty else {
            throw URLError(.userAuthenticationRequired)
        }

        let html = try await client.fetchUsagePageHTML(sessionCookie: cookie)
        let snapshot = try parser.parse(html: html)
        try snapshotStore.save(snapshot)
        WidgetCenter.shared.reloadTimelines(ofKind: AppConstants.widgetKind)
        return snapshot
    }

    func cachedSnapshot() -> UsageSnapshot {
        snapshotStore.load()
    }

    func clear() {
        snapshotStore.clear()
    }
}
