# Profiles

The toolkit is tool- and platform-neutral. Anything personal or stack-specific lives in an optional profile, so the shared plugin stays clean for colleagues.

Two ways of using the toolkit:

| Profile | For | Uses |
| --- | --- | --- |
| **Product and UX** (default) | PMs, BAs and designers at work | Discovery, metrics, releases, UX, build brief. No profile file needed. |
| **Full team** | Someone building the product themselves with Claude Code | Everything above, plus the engineering agents (v0.6) and a personal profile with stack rules. |

## Using a personal profile

1. Copy `personal.example.md` to your **product's** repository as `product/PROFILE.md` (not into this plugin repository).
2. Edit it with your own platform choices and rules.
3. Skills read it if it exists. Discovery ignores stack rules; the build brief (v0.4) turns them into `CLAUDE.md` rules.

Keep personal data, accounts and secrets out of profiles.
