# Routing: which method for which situation

Recommend **one or two** rows, never all of them. Each row names skills that can run the method if they are installed. The toolkit does not copy those skills; it routes to them. If none is installed, use the light guide below the table.

## Routing table

| Situation the coach spots | Method to recommend | What it produces | Installed skills that run it (if present) |
| --- | --- | --- | --- |
| The ask is a solution, not a problem | Problem framing; opportunity canvas; 5 whys | Problem statement, opportunity canvas | `frame-the-story` (story-mapping plugin), `product-discovery-coach` |
| Unclear who it is for or what job they are doing | Jobs to be done; customer interviews (Mom Test style) | Job stories, interview guide, interview summaries | `interview-script`, `summarize-interview`, `value-proposition-canvas`, `understand-users` (story-mapping plugin) |
| Many possible problems, no clear priority | Opportunity solution tree (Torres) | Outcome, opportunities, candidate solutions | `opportunity-solution-tree`, `continuous-discovery` |
| A favoured solution with hidden assumptions | Assumption mapping across the four risks; devil's advocate | Ranked assumption list (impact vs evidence) | `identify-assumptions-new` or `identify-assumptions-existing`, `prioritize-assumptions`, `devils-advocate`, `test-risky-assumptions` (story-mapping plugin) |
| Needs proof before building | Hypothesis-driven testing; pretotyping (fake door, landing page, concierge) | Hypothesis cards with pass/fail thresholds, experiment plan | `hypothesis-coach`, `brainstorm-experiments-new` or `brainstorm-experiments-existing`, `experiment-designer` |
| Ready to shape what to build | Story mapping and release slicing (Patton) | Story map, release slices | `build-the-backbone`, `expand-the-map`, `slice-release-strategy` (story-mapping plugin) |
| Internal or ops process | Process mapping / service blueprint of today's workflow | Current-state map with pain points | `map-todays-journey` (story-mapping plugin), `customer-journey-map` |
| Needs strategic buy-in | One-pager, product brief, lean canvas | One-pager for stakeholders | `one-pager-creator`, `product-brief-writer`, `lean-canvas` |

## Typical picks by track

- **Validate:** problem framing, then assumption mapping, then a hypothesis and pretotype. Skip story mapping unless a backbone sketch explains the test.
- **MLP:** jobs to be done or interviews, then an opportunity solution tree; hand to story mapping for the walking skeleton.
- **Improve:** process mapping of today's workflow with the people doing it, then an opportunity solution tree to rank pains.

## Light guides (when no skill is installed)

Run these in conversation. Keep each to a handful of questions and a short written output.

### Problem framing and 5 whys
1. "What happens today that makes this request necessary?" Ask "why does that matter?" up to five times.
2. Write: *<who> struggles to <job> because <cause>, which leads to <consequence>.*
3. Check: does the statement still make sense with the requested solution removed?

### Opportunity canvas (light)
Who is it for; what problem; how do they cope today; why the business cares; what would change if it worked; how we'd know.

### Jobs to be done
1. "Tell me about the last time you had to <job>." Focus on a real past event.
2. Capture job stories: *When <situation>, I want to <motivation>, so I can <expected outcome>.*
3. Note the current workaround and what it costs them.

### Customer interview guide (Mom Test style)
- Ask about past behaviour, not opinions about the future. No pitching.
- Warm-up (role, context), core (last time it happened, what they did, what it cost, what they tried), wrap-up (who else should we talk to).
- After each interview: three quotes, the job, the current workaround, signals of real pain (time, money, effort spent).

### Opportunity solution tree (light)
1. One outcome at the top (a behaviour or business result, not a feature).
2. Three to six opportunities underneath: needs, pains or desires heard from users.
3. Two or three candidate solutions per chosen opportunity.
4. One assumption test per solution.

### Assumption mapping
1. List assumptions under value, usability, feasibility, viability (and for new ideas: go-to-market, strategy, team).
2. Score each: impact if wrong (high/med/low) and evidence today (none/weak/strong).
3. Top-right (high impact, no evidence) are the riskiest. Give each a cheapest test.

### Hypothesis card
*We believe <users> will <action> because <reason>. We'll know we're right if <metric> reaches <threshold> within <time>.* Set the threshold before the test.

### Pretotypes
Fake door (a button or listing for something that does not exist yet), landing page with sign-up, concierge (do it by hand for a few users), Wizard of Oz (looks automated, a person does it behind the scenes).

### Process mapping
Walk through today's process step by step with someone who does it. For each step: who, what tool, how long, what goes wrong, what workaround. Mark the three worst pains.

### One-pager
Problem, who, evidence, proposed opportunity, what we'll do next and what it costs, how we'll know it worked, the decision needed.
