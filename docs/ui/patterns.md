---
summary: UI patterns — which compositions to use for lists, detail pages, forms, states; the design system lives in packages/ui.
read_when: Before shaping or finalizing any UI; when adding a new component or pattern.
---
# UI patterns

Single source of truth: `packages/ui` (tokens + components) rendered at `/_catalog`.
No second copy of the design system anywhere (no design-tool library). Optimize for
consistency over novelty — this is an internal tool for a handful of users.

## Page patterns
- **List page:** page header (title, primary action) → filter bar → table or grouped list → empty state.
- **Detail page:** header (name, status badge, actions) → key facts grid → tabs (details, documents, activity).
- **Form:** single column, labels above fields, inline validation, primary action bottom-right.
- **Async work:** show job status inline (queued / running / done / failed + retry), never a blocking spinner.

## Required states (wrap-up checks these)
Loading (skeleton) · empty (explains + next action) · error (message + retry) · partial data · long text/overflow.

## Rules
- Tokens only: colors, spacing, radii, type from `packages/ui/tokens`. Lint enforces it.
- New component? Add it to `packages/ui`, to `/_catalog`, and a line here.
- Exploration: variants go to `/_explore/<id>/a|b|c` and are deleted at wrap-up.
