---
name: ui-shape
description: Build the UI for a change as real screens on fixtures (no backend) using packages/ui, optionally 2–3 variants, and capture screenshots for the G2 brief. Use for the Shape station and decisions tagged ui.
---
# UI shape

"Mockup" here means **real UI, real components, real routes, fake data**. It is not thrown away.

## Steps
1. Read `context.md`, proposal + scenarios, `decisions.md`, `docs/ui/patterns.md`, `/_catalog`.
2. Build routes/screens in `apps/web` using only `packages/ui` components and tokens. Data via
   a fixture-backed client (fake API module), not the real backend.
3. Unclear UX direction? Build up to 3 variants at `/_explore/<id>/a|b|c` and turn the choice
   into an open decision in the brief. Otherwise build one.
4. Cover the scenarios' happy paths; stub states minimally (wrap-up finalizes them).
5. Need a component that doesn't exist? Add it to `packages/ui` + `/_catalog` + one line in
   `docs/ui/patterns.md`; mention it in the brief.
6. `factory preview up <id>`; take screenshots of each key screen with Playwright into
   `factory/runs/<N>-shots/` and link them in the brief.
7. Commit: `shape(<id>): … (#N)`. Hand off to `gate-brief` (gate `preview`) with a click path.

## Delta mode
After a `ui` decision: change only what D-n requires, re-screenshot affected screens, and say
"changed since last G2" in the brief.
