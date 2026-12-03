---
name: retro
description: After an issue is merged, measure how the factory performed on it, write factory/retros/<id>.md, update the friction ledger, and open kind:factory issues for recurring friction. Use for the Improve station and weekly roll-ups.
---
# Retro

## Gather (facts first)
- Events: `factory/runs/<N>.jsonl` (start, station_start/end, gate_posted/answered, previews, human tasks).
- Issue timeline: `gh issue view <N> --comments` (human replies = human touches).
- PR: `gh pr view <pr> --json commits,reviews,createdAt,mergedAt`; CI: `gh run list --branch fx/<id> --json conclusion,createdAt,updatedAt`.
- Change folder: decisions (human vs agent; how many after G2), review.md rounds and severities.

## Write `factory/retros/<id>.md` (template `factory/templates/retro.md`)
- Numbers table filled from data (show your arithmetic for durations).
- Friction: specific, with evidence (event lines, comment links), categorized
  technical / process / knowledge / quality-escape / vendor.
- Max 3 proposed improvements, each naming the file/skill to change and the metric it should move.

## Ledger
Update `factory/friction.md`: increment matching rows (same root cause, not same wording) or
add new ones. If a row reaches count ≥ 3 (≥ 2 for quality escapes) and has no issue, open one
with the `factory-improvement` template (`kind:factory`, `status:backlog`) and link it.

## Weekly roll-up
`factory/retros/week-YYYY-WW.md`: trends of the numbers across the week's retros, top 3 friction
items, improvements shipped and whether their metric moved.

Commit `retro(<id>): … ` on main via a small PR (or on the change branch before merge if the lead
runs it pre-merge).
