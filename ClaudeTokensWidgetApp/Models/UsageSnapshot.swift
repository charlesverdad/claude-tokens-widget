import Foundation

struct UsageMetric: Codable, Hashable {
    let title: String
    let percentageUsed: Int?
    let resetDescription: String?
}

struct UsageSnapshot: Codable, Hashable {
    let fetchedAt: Date
    let session: UsageMetric
    let weekly: UsageMetric
    let sonnet: UsageMetric?

    static let empty = UsageSnapshot(
        fetchedAt: .distantPast,
        session: UsageMetric(title: "Current session", percentageUsed: nil, resetDescription: nil),
        weekly: UsageMetric(title: "Weekly", percentageUsed: nil, resetDescription: nil),
        sonnet: nil
    )
}
