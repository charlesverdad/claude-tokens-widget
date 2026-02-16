# Claude Tokens macOS Widget

A SwiftUI + WidgetKit macOS project for tracking Claude Code subscription usage:

- Current session usage percentage + reset countdown
- Weekly usage percentage + reset time
- Optional Sonnet-only section if detected

## User flow
1. Launch app and click **Connect Claude Account**.
2. Sign in to Claude in secure web auth.
3. App refreshes usage from Claude usage page.
4. Widget displays latest snapshot on desktop.

## Security model
- Session artifact stored in macOS Keychain (`ClaudeSessionStore`).
- Widget reads only derived usage snapshot from App Group storage.
- Sign out clears Keychain and cached snapshot.

## Project layout
- `ClaudeTokensWidgetApp/`: app source
- `ClaudeTokensWidgetExtension/`: WidgetKit extension
- `docs/`: planning docs and security plan

## Notes for production hardening
- Replace placeholder callback exchange in `ClaudeAuthManager` with a real server-side auth exchange.
- Add domain pinning / stricter redirect handling.
- Add integration tests against stable usage fixtures.
