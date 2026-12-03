---
name: pm-spec
description: Turn a ready GitHub issue into an OpenSpec change (proposal, spec deltas with scenarios, tasks, context, decisions) and post the G1 spec brief. Use for the Spec station.
---
# PM spec

## Inputs
Issue #N (`gh issue view N --comments`), `openspec/specs/` (current behavior), `docs/INDEX.md`.

## Steps
1. Change id = `<N>-<slug>` (same as the worktree). Create the change with the OpenSpec CLI
   (`openspec` — see `openspec --help`), or by convention under `openspec/changes/<id>/`.
2. `proposal.md`: Why · What changes (user-facing) · Out of scope · Acceptance (bullets that map
   1:1 to scenarios) · Risks.
3. Spec deltas under `specs/<capability>/spec.md`: requirements with SHALL/MUST and at least one
   `#### Scenario:` (Given/When/Then) each. Scenarios become e2e tests later — make them testable.
4. `tasks.md`: checklist grouped as Shape / Wrap-up. No implementation detail beyond what's needed.
5. `context.md` from `factory/templates/change-context.md` — ≤10 entries, each with why; add
   "Not relevant" to prevent wandering.
6. `decisions.md` from `factory/templates/decisions.md`; record your own scoping calls as D-n
   (By: agent:pm-spec).
7. Risk triage → labels: `needs:arch-gate` (PIPELINE.md triggers), `risk:*` as applicable.
8. Run `openspec validate <id>` if available. Commit: `spec(<id>): proposal and deltas (#N)`.
9. Open decisions: only questions whose answer changes scope or UX. Numbered, 2–3 options each,
   with your recommendation. Prefer making a reasonable call + recording it over asking.
10. Hand off to `gate-brief` for gate `spec` (include the architecture summary once `architect`
    has run, if the lead runs them together).
