---
name: record-decision
description: Record a decision (from a gate reply, issue comment or chat) in the change's decisions.md, update the affected artifacts in the same commit, and return which stations must re-run. Use before acting on ANY human request or agent judgment call that changes scope, design, UI, data or tests.
---
# Record decision

A decision that isn't in `decisions.md` doesn't exist. Record first, act second.

## Steps
1. Open `openspec/changes/<id>/decisions.md`; next number = last D-n + 1.
2. Append an entry using `factory/templates/decision-entry.md`. Quote the human's words briefly in
   **Source** with a link (issue comment URL). One decision per entry; split compound requests.
3. If it replaces an earlier decision, set **Supersedes** — never edit old entries.
4. **Affects** tags: `spec` `architecture` `data` `api` `ui` `tests`. Be honest: a UX change
   that needs a new endpoint is `ui, api`.
5. In the same commit, update what the decision changes *at the document level*:
   proposal/spec deltas (`spec`), design.md (`architecture|data|api`), a "UI notes" section in
   design.md (`ui`). Code changes come later from the re-run stations.
6. `ADR candidate: yes` if it's cross-cutting or hard to reverse.
7. Recorded after G2? Add the `needs:final-qa` label.
8. Commit `decision(<id>): D-n <title> (#N)` and reply on the issue:
   "Recorded D-n. Re-running: <stations>." Return the station list to the lead using the
   mapping in PIPELINE.md (mid-flow change protocol).
