---
name: gate-brief
description: Write a phone-friendly gate brief from factory/templates/gate-brief.md and post it with `factory gate`. Use whenever a station reaches a human gate (spec, arch, preview, final, merge).
---
# Gate brief

The human reads this on a phone between other things. Optimize for a 60-second decision.

## Rules
- Fill `factory/templates/gate-brief.md`; ≤ ~40 lines. Write to `factory/runs/<N>-<gate>-brief.md`.
- **Ask** in one sentence. Open decisions numbered, each with 2–3 lettered options and a
  recommendation with a one-line reason, so `/answers 1A 2B` works.
- Only ask what changes scope, UX or risk. Everything else: decide, record (D-n), and list
  under "Decisions made".
- "What changed": user-facing language. For repeated gates, lead with "Since last brief".
- Preview gates: URL (`factory preview url <id>`), test user, a 3–6 step click path,
  screenshot links. Merge gate: CI status, review findings resolved, risk approvals with links.
- List triggered conditional/risk gates under Risks.
- Post: `factory gate <N> <gate> factory/runs/<N>-<gate>-brief.md`. Commit the brief file.
