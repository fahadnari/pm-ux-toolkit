# Workspace templates

These files are how the roles in the toolkit hand work to each other. Each agent or skill reads the files from the step before, writes one file, and stops for a human to approve it.

Copy them into a `product/` folder at the root of each product's repository (or a shared folder for a claude.ai Project). The skills create them for you from these templates when they are missing, so you rarely need to copy them by hand.

| File | Written by | Approved when |
| --- | --- | --- |
| `PRODUCT.md` | Discovery coach | The problem, users and riskiest assumptions are agreed |
| `METRICS.md` | Metrics and release (v0.2) | The metric, baseline, target and guardrails are agreed |
| `RELEASES.md` | Metrics and release (v0.2) | The first release card is agreed |
| `UX.md` | UX designer (v0.3) | Research summary, then flows, then screens are agreed |
| `PRIVACY.md` | Privacy and threat model (v0.5) | The data map and controls are agreed |
| `BACKLOG.md` | Build brief (v0.4) | Stories for the release meet the definition of ready |
| `LEARNINGS.md` | Release and learn (v0.6) | The pivot, persevere or stop decision is recorded |

## Status block

Every file starts with the same front matter, so `/next-step` can tell what is done:

```yaml
---
status: draft        # draft | in-review | approved
owner:               # the person accountable for this file
approved_by:         # who approved it (blank until approved)
approved_on:         # YYYY-MM-DD
track:               # validate | mlp | improve (copied from PRODUCT.md)
---
```

Agents set `draft` or `in-review`. A file becomes `approved` only when a person explicitly approves it; the agent then records the status, who and when.

## Rules for all files

- Write for a colleague who was not in the room. Plain language, short sentences.
- Mark every claim as **evidence** (we saw it, with a source) or **assumption** (we believe it).
- Quote problems in the users' own words where you can.
- Keep personal data out. Use roles ("main parent", "warehouse supervisor"), not names.
