import SwiftUI
import WidgetKit

struct UsageEntry: TimelineEntry {
    let date: Date
    let snapshot: UsageSnapshot
}

struct Provider: TimelineProvider {
    private let store = SharedSnapshotStore()

    func placeholder(in context: Context) -> UsageEntry {
        UsageEntry(date: .now, snapshot: .empty)
    }

    func getSnapshot(in context: Context, completion: @escaping (UsageEntry) -> Void) {
        completion(UsageEntry(date: .now, snapshot: store.load()))
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<UsageEntry>) -> Void) {
        let entry = UsageEntry(date: .now, snapshot: store.load())
        let refreshDate = Calendar.current.date(byAdding: .minute, value: 30, to: .now) ?? .now.addingTimeInterval(1800)
        completion(Timeline(entries: [entry], policy: .after(refreshDate)))
    }
}

struct ClaudeTokensWidgetEntryView: View {
    var entry: Provider.Entry

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Claude Usage")
                .font(.headline)

            metricRow(metric: entry.snapshot.session, icon: "bolt.fill")
            metricRow(metric: entry.snapshot.weekly, icon: "calendar")

            Text("Updated \(entry.snapshot.fetchedAt, style: .time)")
                .font(.caption2)
                .foregroundStyle(.secondary)
        }
        .padding()
    }

    private func metricRow(metric: UsageMetric, icon: String) -> some View {
        HStack(spacing: 8) {
            Image(systemName: icon)
                .foregroundStyle(.blue)

            VStack(alignment: .leading, spacing: 2) {
                Text(metric.title)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                Text(metric.percentageUsed.map { "\($0)% used" } ?? "No data")
                    .font(.body.bold())
                if let reset = metric.resetDescription {
                    Text("Resets: \(reset)")
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                }
            }
            Spacer()
        }
    }
}

struct ClaudeTokensUsageWidget: Widget {
    let kind: String = AppConstants.widgetKind

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: Provider()) { entry in
            ClaudeTokensWidgetEntryView(entry: entry)
        }
        .configurationDisplayName("Claude Token Usage")
        .description("Track session and weekly token usage at a glance.")
        .supportedFamilies([.systemSmall, .systemMedium, .systemLarge])
    }
}

#Preview(as: .systemMedium) {
    ClaudeTokensUsageWidget()
} timeline: {
    UsageEntry(date: .now, snapshot: .empty)
}
