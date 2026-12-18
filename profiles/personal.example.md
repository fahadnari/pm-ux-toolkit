---
profile: full-team
---

# Personal profile (example)

Copy to `product/PROFILE.md` in a product repository and edit. Only the build brief and engineering agents use the stack rules. Discovery and UX stay neutral, but UX may use the platform preference as a starting point to challenge, not a decision.

## Platform preference
- Default to a native iOS app for daily personal use; fall back to a private responsive web prototype for early testing.

## Stack rules (used by the build brief)
- SwiftUI, iOS 17+, Swift concurrency.
- Dynamic Type and VoiceOver labels on every screen.
- Secrets in the Keychain; never in code or the repository.
- XCUITest for end-to-end flows; Xcode Cloud or GitHub Actions for CI.

## Working style
- Short evenings: keep iterations to two or three days.
- Show a demo at the end of each iteration.
