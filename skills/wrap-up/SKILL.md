---
name: wrap-up
description: Finish an approved change — full implementation, final UI states, unit/golden/API/e2e/visual tests, docs, ADRs and OpenSpec archive — and prepare it for cross-vendor review. Use for the Wrap-up station after G2 approval.
---
# Wrap-up

## Checklist (all must be true before handing to review)
1. **Implementation:** `implement` in full mode; tasks.md all ticked or explicitly deferred (D-n).
2. **UI final:** every screen has loading / empty / error / overflow states (docs/ui/patterns.md);
   keyboard and a11y basics; delete `/_explore/<id>/*` variants.
3. **Tests:**
   - unit for new core logic; golden fixtures for any new financial output
   - API tests for new endpoints
   - Playwright e2e: one test per spec scenario (roles/test-ids, test-login, seeded fixtures, no sleeps)
   - axe check on new pages; visual snapshots (`toHaveScreenshot`) for new/changed screens
   - LLM features: eval run against fixtures; real-provider eval only if `risk:prompt`
4. **Docs:** update affected docs (+ frontmatter), `node factory/scripts/build-docs-index.mjs`;
   ADR for each `ADR candidate: yes` (docs/adr, linking D-n).
5. **OpenSpec:** `openspec archive <id>` so deltas fold into `openspec/specs/` (or follow the CLI's
   flow); verify `openspec validate`.
6. **Final-QA trigger:** set `needs:final-qa` if visuals/behavior changed beyond what G2 approved.
7. CI green. Mark the PR ready for review only after the Codex review round passes.
8. Commit in logical steps; push; comment on the issue with a short summary.
