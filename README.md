# pm-ux-toolkit

A product team made of Claude skills and agents. It takes a fuzzy idea or request to a tested release, the way a product manager, UX designer and engineering team would: triage the type of work, run discovery with the right method, set success metrics, plan releases, design the experience, then hand buildable requirements to engineering.

Agents propose, draft and challenge; **you decide**. Every step writes one workspace file and stops for your approval before the next step picks it up.

> **Status: v0.1.0.** This version contains the discovery coach (with work-type triage), the product lead router and the shared workspace templates. Later versions add the rest; see [Roadmap](#roadmap).

## What's inside

| Piece | Type | What it does | Writes |
| --- | --- | --- | --- |
| [`discovery-coach`](skills/discovery-coach/SKILL.md) | Skill | Triages the work into one of three tracks, asks five diagnostic questions, recommends one or two discovery methods and runs them with you | `PRODUCT.md` |
| [`next-step`](skills/next-step/SKILL.md) | Skill | Product lead: reads the workspace, says where you are, what is approved and what to do next | Status summary |
| [`templates/`](templates/) | Templates | `PRODUCT.md`, `METRICS.md`, `RELEASES.md`, `UX.md`, `PRIVACY.md`, `BACKLOG.md`, `LEARNINGS.md` | |
| [`profiles/`](profiles/) | Optional | Personal or stack-specific rules, kept out of the shared toolkit | |

### The three tracks

| Track | When | First release |
| --- | --- | --- |
| Validate a new idea | No evidence anyone wants it yet | A fake door, landing page or concierge test |
| Minimum lovable product | Demand looks real; need direction | A walking skeleton of the core job |
| Improve an internal or ops product | Users and a business process exist | A release that removes the biggest measured pain |

## Install

### Option 1: Claude Code plugin (recommended)

In Claude Code, run:

```
/plugin install pm-ux-toolkit --marketplace fahadnari/pm-ux-toolkit
```

On older Claude Code versions, add the marketplace first, then install:

```
/plugin marketplace add fahadnari/pm-ux-toolkit
/plugin install pm-ux-toolkit@pm-ux-toolkit-marketplace
```

The same commands work in a shell as `claude plugin marketplace add ...` and `claude plugin install ...`.

The repository is private, so each person installing it needs read access to it on GitHub (or a fork or copy in your organisation's GitHub). To roll it out to a whole team, an admin can add the marketplace to the team's managed settings.

Skills are then available as `/pm-ux-toolkit:discovery-coach` and `/pm-ux-toolkit:next-step`, and Claude also picks them up automatically when you describe the task ("I have an idea for...", "where are we on this product?").

**Updating:** run `/plugin marketplace update pm-ux-toolkit-marketplace`, or enable auto-update for the marketplace in `/plugin`.

### Option 2: Single skills for claude.ai (no Claude Code needed)

Colleagues who only use claude.ai can upload individual skills:

1. Build the zips (needs `bash` and `zip`):
   ```
   ./scripts/build-skill-zips.sh
   ```
   This writes `dist/discovery-coach.zip` and `dist/next-step.zip`. Each zip includes the workspace templates, so the skill works on its own.
2. In claude.ai, open **Settings > Capabilities > Skills**, choose **Upload skill**, and pick a zip.
3. Turn the skill on. Start a chat (ideally inside a Project, so the workspace files sit together) and say "start discovery on ...".

Organisation admins can also provision skills for everyone from the admin settings.

### Option 3: Try it locally without installing

```
git clone https://github.com/fahadnari/pm-ux-toolkit
claude --plugin-dir ./pm-ux-toolkit
```

## How to use it

1. **Start discovery:** "Start discovery on: <one-line idea or request>". The coach triages the work, asks questions, suggests a method or two, and writes `product/PRODUCT.md` for you to approve.
2. **Check where you are:** "/next-step" (or "where are we?"). The product lead reads the workspace and names the next step.
3. **Approve** each file by telling Claude you approve it; it records who and when in the file's front matter.

### Workspace files

The skills keep their outputs in a `product/` folder in each product's repository (or in a claude.ai Project's files). Each file starts with a status block (`draft`, `in-review`, `approved`) so the product lead can track progress. See [templates/README.md](templates/README.md).

### Works with your other skills

The toolkit routes to skills you already have instead of copying them. When one is installed, the discovery coach hands over to it; when not, it runs a light version itself. Examples:

- **Story-mapping plugin:** `frame-the-story`, `understand-users`, `map-todays-journey`, `build-the-backbone`, `slice-release-strategy`, `test-risky-assumptions`, `identify-metrics`
- **Discovery skills:** `opportunity-solution-tree`, `continuous-discovery`, `interview-script`, `summarize-interview`, `identify-assumptions-new` / `-existing`, `prioritize-assumptions`, `devils-advocate`, `hypothesis-coach`, `experiment-designer`, `value-proposition-canvas`
- **Stakeholder docs:** `one-pager-creator`, `product-brief-writer`, `lean-canvas`, `prd-generator`

None of these are required.

## Principles

- Coach, don't lecture: diagnose first, then recommend one or two methods with reasons.
- Problem before solution; evidence separated from assumption.
- Tool and platform neutral. Platform and stack rules live only in an optional [profile](profiles/).
- No personal data in workspace files: refer to people by role.

## Roadmap

| Version | Adds |
| --- | --- |
| 0.1 | Templates, discovery coach with triage, product lead (`next-step`) |
| 0.2 | Metrics and release card skill (`METRICS.md`, `RELEASES.md`) |
| 0.3 | UX designer agent: understand, then design (`UX.md`) |
| 0.4 | Build brief: requirements pack and definition of ready (`BACKLOG.md`, `CLAUDE.md` rules) |
| 0.5 | Privacy and threat model (`PRIVACY.md`) |
| 0.6 | Engineering team agents and the iteration loop; release and learn (`LEARNINGS.md`) |

## Repository layout

```
.claude-plugin/
  plugin.json          plugin manifest
  marketplace.json     lets the repo be installed as a marketplace
skills/
  discovery-coach/     SKILL.md + references/ (tracks, frameworks, challenge prompts)
  next-step/           SKILL.md
templates/             workspace file templates
profiles/              optional personal profile example
scripts/
  build-skill-zips.sh  packages each skill for claude.ai upload
```

## Contributing a change

1. Edit the skill or template.
2. Validate: `claude plugin validate .`
3. Try it on two or three sample ideas, including one real work problem, and check the output against the "What good looks like" list in the skill.
4. Fix the instructions, not the output. Bump `version` in `.claude-plugin/plugin.json` and note the change in [CHANGELOG.md](CHANGELOG.md).
