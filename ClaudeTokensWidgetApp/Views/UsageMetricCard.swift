import SwiftUI

struct UsageMetricCard: View {
    let metric: UsageMetric

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(metric.title)
                .font(.headline)

            if let percentage = metric.percentageUsed {
                ProgressView(value: Double(percentage), total: 100)
                    .tint(percentage > 80 ? .red : .blue)
                Text("\(percentage)% used")
                    .font(.title3.bold())
            } else {
                Text("Usage unavailable")
                    .foregroundStyle(.secondary)
            }

            if let reset = metric.resetDescription {
                Text("Resets: \(reset)")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
        }
        .padding()
        .background(.quaternary.opacity(0.25))
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}
