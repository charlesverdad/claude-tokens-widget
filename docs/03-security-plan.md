# Security Plan — Claude Tokens macOS Widget

## Security goals
- Never persist plaintext session credentials outside Keychain.
- Keep widget data minimal (only percentages, reset strings, timestamps).
- Ensure users can revoke access instantly.

## Login flow
1. User taps **Connect Claude Account**.
2. App starts `ASWebAuthenticationSession` for `https://claude.ai/login`.
3. After successful authentication, app obtains authenticated cookie context.
4. Session token (or cookie header representation) is encrypted by Keychain Services.

## Storage model
- **Keychain**: session credential only.
- **App Group shared defaults/file**: non-sensitive usage snapshot only.
- No token in logs.

## Transport protection
- HTTPS-only requests.
- Use `URLSessionConfiguration.ephemeral` for auth requests.
- Reject redirects to non-`claude.ai` domains.

## Privacy controls
- Local-only processing by default.
- No third-party analytics.
- One-tap **Sign out + wipe data**.

## Threat mitigations
- Session theft via local files: mitigated by Keychain and no plaintext storage.
- Widget leaks: store only derived values (percent/reset text), never raw token.
- Site markup drift: fail closed with parse error state rather than guessing.

## Operational guidance
- Provide clear warning when Claude changes page structure.
- Encourage users to periodically re-authenticate.
