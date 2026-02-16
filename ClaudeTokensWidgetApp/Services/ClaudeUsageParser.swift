import Foundation

struct ClaudeUsageParser {
    func parse(html: String, now: Date = .now) throws -> UsageSnapshot {
        let normalized = html.replacingOccurrences(of: "\n", with: " ")

        let sessionPercent = extractPercentage(after: "Current session", in: normalized)
        let sessionReset = extractReset(after: "Current session", in: normalized)

        let weeklyPercent = extractPercentage(after: "Weekly limits", in: normalized)
        let weeklyReset = extractReset(after: "All models", in: normalized) ?? extractReset(after: "Weekly limits", in: normalized)

        guard sessionPercent != nil || sessionReset != nil else {
            throw UsageParsingError.missingSession
        }

        guard weeklyPercent != nil || weeklyReset != nil else {
            throw UsageParsingError.missingWeekly
        }

        let sonnetPercent = extractPercentage(after: "Sonnet only", in: normalized)
        let sonnetReset = extractReset(after: "Sonnet only", in: normalized)

        return UsageSnapshot(
            fetchedAt: now,
            session: UsageMetric(title: "Current session", percentageUsed: sessionPercent, resetDescription: sessionReset),
            weekly: UsageMetric(title: "Weekly limits", percentageUsed: weeklyPercent, resetDescription: weeklyReset),
            sonnet: UsageMetric(title: "Sonnet only", percentageUsed: sonnetPercent, resetDescription: sonnetReset)
        )
    }

    private func extractPercentage(after anchor: String, in html: String) -> Int? {
        guard let range = html.range(of: anchor) else { return nil }
        let tail = String(html[range.upperBound...].prefix(300))

        let regex = try? NSRegularExpression(pattern: "(\\d{1,3})%\\s*used", options: .caseInsensitive)
        guard let match = regex?.firstMatch(in: tail, range: NSRange(tail.startIndex..., in: tail)),
              let percentRange = Range(match.range(at: 1), in: tail) else {
            return nil
        }

        return Int(tail[percentRange])
    }

    private func extractReset(after anchor: String, in html: String) -> String? {
        guard let range = html.range(of: anchor) else { return nil }
        let tail = String(html[range.upperBound...].prefix(320))

        let regex = try? NSRegularExpression(pattern: "Resets\\s+in\\s+([A-Za-z0-9 :]+(?:min|hr|hrs))|Resets\\s+([A-Za-z]{3}\\s+\\d{1,2}:\\d{2}\\s+[AP]M)", options: .caseInsensitive)
        guard let match = regex?.firstMatch(in: tail, range: NSRange(tail.startIndex..., in: tail)) else {
            return nil
        }

        for idx in 1..<match.numberOfRanges {
            let nsRange = match.range(at: idx)
            if nsRange.location != NSNotFound, let range = Range(nsRange, in: tail) {
                return String(tail[range]).trimmingCharacters(in: .whitespacesAndNewlines)
            }
        }

        return nil
    }
}
