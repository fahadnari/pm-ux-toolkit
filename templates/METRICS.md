---
status: draft
owner:
approved_by:
approved_on:
track:
---

# Outcomes and metrics: <product>

## 1. Kind of work

- **Test (validate or learn)** or **improvement (change behaviour)**: <pick one>

## 2. Statement

- **If a test, hypothesis:** We believe <users> will <action> because <reason>. We'll know we're right if <metric> reaches <threshold> within <time>.
- **If an improvement, outcome:** <Users> can <do the job> with less <time, effort, errors>.

## 3. Metric tree

```
Business goal: <...>
  Product outcome: <...>
    User behaviour 1: <...>
    User behaviour 2: <...>
```

## 4. Measurement plan

| | Metric | Baseline (measured or estimated) | Target or pass mark | How captured | When read |
| --- | --- | --- | --- | --- | --- |
| One metric that matters | | | | analytics event / observed task / spot check | <date or # users> |
| Guardrail | | | must not get worse than | | |

Set the threshold before results arrive. Do not change it afterwards.

## 5. Decision rule

- Test: pivot | persevere | stop, against the threshold above.
- Improvement: keep | iterate | roll back, against the baseline above.
