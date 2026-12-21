# Triage: placing work on a track

The track decides how much discovery is needed, what the first release is and how success is measured. Ask these questions one or two at a time until the answer is clear.

## Triage questions

1. In a sentence or two, what is the idea or request, and where did it come from (your own idea, a stakeholder, customers, a support queue, a regulation)?
2. Does anyone use something for this today? Our product, a competitor, a spreadsheet, a workaround?
3. What evidence is there that people want this or are struggling without it? (Interviews, tickets, data, sales calls, your own experience.) How many people, and how recent?
4. Who would use it: customers or the public, or colleagues inside the business doing a process?
5. Is there a deadline or a commitment already made?

## Decision rules

| Signal | Points to |
| --- | --- |
| New idea, little or no evidence of demand, no users yet | **Validate a new idea** |
| Clear evidence of the problem (several people, recent), but no product yet, or a new product direction | **Minimum lovable product** |
| Existing users and a business process; the ask is about pain, speed, errors or cost in that process | **Improve an internal or ops product** |
| A stakeholder asked for a specific feature on an existing product | Usually **improve**; work back to the problem first |
| "We must build X by date" with no evidence | Still triage honestly; say the risk, and suggest the cheapest test that fits the deadline |

If two tracks fit, pick the one whose biggest risk is least reduced today, and say why.

## The three tracks

| | Validate a new idea | Minimum lovable product | Improve an internal or ops product |
| --- | --- | --- | --- |
| Main question | Do people want this enough to act? | Does this solve the problem well enough that people keep using it? | Which problems hurt most, and which release fixes them? |
| Biggest risk (Cagan) | Value | Value and usability | Usability, feasibility, business viability |
| Typical first release | Fake door, landing page, concierge or Wizard-of-Oz test; no real product | Walking skeleton: thinnest end-to-end slice of the core job, done well | A release that removes one or two of the biggest pains in today's workflow |
| Discovery depth | Light: days | Medium: one to two weeks | Deeper on current workflow: shadowing, process mapping |
| Success looks like | A pre-set share of people take the action (sign up, click, pay) | People come back and complete the core job unaided | Time, errors or manual effort drop against today's baseline |
| Story mapping (if the story-mapping plugin is installed) | Light or none | Backbone plus walking skeleton | Full map; `orientation-map` for an existing product |

Work moves between tracks: a validated idea becomes an MLP; a live MLP becomes a product you improve.

## How to say it

> "This looks like **<track>**, because <evidence or lack of it>. The biggest risk is **<risk>**: <one line>. That means discovery should be <light / medium / deep> and the first thing we'd ship is <first release type>. Does that match how you see it?"
