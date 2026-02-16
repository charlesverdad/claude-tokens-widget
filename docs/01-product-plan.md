# Product Plan — Claude Tokens macOS Widget

## Problem
Claude Code users need at-a-glance visibility into token usage without opening the Claude usage page repeatedly.

## Primary user outcomes
1. See **current session usage %** quickly.
2. See **current session reset time** clearly.
3. See **weekly usage %** quickly.
4. See **weekly reset time** clearly.

## UX principles
- Keep the widget readable in under 2 seconds.
- Use color + text labels so users do not rely on color alone.
- Show stale-data state and last refresh timestamp.
- Require explicit sign-in and allow logout any time.

## Widget layouts
### Small widget
- Two circular meters:
  - Session
  - Weekly
- Each meter shows percentage in center.
- Footer line: nearest upcoming reset.

### Medium widget
- Two horizontal progress rows:
  - Session (percent + reset)
  - Weekly (percent + reset)
- Optional third row for Sonnet-only usage if available.
- Last updated timestamp.

### Large widget
- Same as medium plus:
  - Trend hint (up/down from previous fetch)
  - Data freshness card
  - Quick action deep links to app

## App companion screens
1. **Onboarding**: explain required access and privacy.
2. **Secure sign-in**: web auth flow for Claude.
3. **Dashboard**: live usage cards mirroring widget.
4. **Settings**:
   - refresh interval
   - background refresh toggle
   - sign out and clear data

## Error states
- Not signed in
- Parsing failed
- Network unavailable
- Claude page format changed

Each error includes a clear CTA (Sign In, Retry, Open App).
