import Foundation

struct SharedSnapshotStore {
    private let key = "usageSnapshot"

    func save(_ snapshot: UsageSnapshot) throws {
        let defaults = UserDefaults(suiteName: AppConstants.appGroupID)
        let data = try JSONEncoder().encode(snapshot)
        defaults?.set(data, forKey: key)
    }

    func load() -> UsageSnapshot {
        let defaults = UserDefaults(suiteName: AppConstants.appGroupID)
        guard let data = defaults?.data(forKey: key),
              let snapshot = try? JSONDecoder().decode(UsageSnapshot.self, from: data) else {
            return .empty
        }
        return snapshot
    }

    func clear() {
        let defaults = UserDefaults(suiteName: AppConstants.appGroupID)
        defaults?.removeObject(forKey: key)
    }
}
