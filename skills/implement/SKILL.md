---
name: implement
description: Implement an OpenSpec change on its branch — shape mode (thin slice, only what the UX needs) or full mode (backend, migrations, jobs, real data paths) — following tasks.md and design.md. Use in Shape and Wrap-up stations.
---
# Implement

## Modes
- **shape:** only what's needed to judge UX on the preview (fixture-backed client, maybe one
  real read endpoint). No migrations unless design.md says shape needs them.
- **full:** everything in design.md: migrations (Drizzle), core functions, API, jobs, wiring the
  UI from fixtures to the real API, audit_log writes, llm_calls logging.

## Rules
- Work from `tasks.md`; tick boxes as you go. If reality contradicts design.md, stop and record
  a decision (`record-decision`) instead of silently diverging.
- Logic in `packages/core` (pure, unit-tested). Apps stay thin.
- Never edit `**/golden/**` expected values unless `risk:golden` is approved.
- Write tests with the code: unit for core, API tests for endpoints. E2E belongs to wrap-up.
- Run `pnpm typecheck && pnpm test` before each commit. Small commits: `feat(<area>): … (#N)`.
- Push the branch; open a **draft** PR at the end of shape mode (body from the PR template).
