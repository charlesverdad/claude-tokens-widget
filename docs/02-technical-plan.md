# Technical Plan — Claude Tokens macOS Widget

## Architecture
- **macOS app target** (SwiftUI): onboarding, authentication, settings, diagnostics.
- **Widget extension** (WidgetKit): renders usage from shared cache.
- **Shared module**: models, parser, storage, and networking helpers.

## Data flow
1. User signs in using `ASWebAuthenticationSession` to `claude.ai`.
2. Session cookie/token is extracted and stored in Keychain.
3. Background refresh task fetches usage page HTML.
4. Parser extracts:
   - current session percentage
   - current session reset time text
   - weekly percentage
   - weekly reset time text
   - optional sonnet percentage/reset
5. App writes parsed `UsageSnapshot` JSON into App Group shared defaults/file.
6. Widget timeline provider reads shared snapshot and renders UI.

## Core components
- `ClaudeAuthManager`: authentication lifecycle.
- `ClaudeSessionStore`: Keychain-backed secure token storage.
- `ClaudeUsageClient`: network calls with authenticated session.
- `ClaudeUsageParser`: resilient text parsing with regex + normalization.
- `UsageRepository`: orchestrates fetch/parse/store and refresh schedule.
- `SharedSnapshotStore`: app-group serialization for widget consumption.

## Refresh strategy
- Foreground app: manual refresh + periodic refresh (e.g. every 15 min).
- Widget timeline: update every 30 min or after app refresh pushes reload.
- Backoff when parse/network fails.

## Observability
- Structured logs via `Logger`.
- Diagnostics view in app:
  - last fetch status
  - last parse status
  - sanitized raw snippets for debugging

## Extensibility
- Add support for additional model tiers later.
- Move from HTML scraping to official API endpoint when available.
