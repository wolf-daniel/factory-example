# Dry-run backlog

Created as GitHub issues by `factory/scripts/seed-backlog.sh`. Each one exercises a part of
the factory; app quality is irrelevant.

| File | Exercises | Run |
|------|-----------|-----|
| 01 deals by stage | spec → shape → preview → G2, UI-only path | Run 1 (you orchestrate by hand) |
| 02 memo upload + extraction | worker, storage, LLM fake vs real, evals | Run 2 (lead agent) |
| 03 NOI / cap-rate calculator | golden tests, `risk:golden` gate | Run 3 (parallel) |
| 04 inline edit of terms + audit | G1b architecture gate, schema change, **forced mid-flow UX change** | Run 2 |
| 05 weekly digest + alert-as-code | scheduled job, `human-task` + `factory verify` | Run 3 (parallel) |

## Run 1 — you are the orchestrator (issue 01)
1. On GitHub set `status:ready` on issue 01. Then: `factory start <n>` → `cd` into the printed worktree.
2. In Claude Code (in the worktree): "Use the pm-spec skill for issue #<n>." Read the brief it
   posts; reply on the issue from your phone (`/answers …` or `/approve`).
3. "Use the architect skill for #<n>." (Expect no G1b for 01.)
4. `factory advance <n> shape` → "Use the ui-shape skill for #<n>", then implement (shape mode).
   `factory preview up <id>` → open on phone → gate-brief → reply.
5. `factory advance <n> wrap-up` → "Use the wrap-up skill for #<n>."
6. `factory advance <n> review` → in Codex (same worktree): "Use the review skill, code mode, for #<n>."
7. Fix findings (Claude), `factory advance <n> pr`, merge yourself, `factory advance <n> done`.
8. "Use the retro skill for #<n>." Then **you** add your own observations: what was missing
   in the contracts? Fix the files, not the prompts.

## Run 2 — the lead agent orchestrates (issues 02, 04)
In Traycer, one Task per issue: "Use the lead skill to run issue #<n> through factory/PIPELINE.md.
Use Codex (child agent or `codex exec`) for review stations." Answer gates from your phone.
On 04, at G2 reply with `/changes` that alter the UX *and* require an API change, and check that
decisions.md, design.md and an ADR all reflect it.

## Run 3 — parallel + improve (issues 03, 05)
Run both at once. On 05 let the agent create the human task, do it yourself, `factory verify`.
Afterwards run retros for both and push one friction-ledger improvement through the pipeline
as a `kind:factory` issue. Compare the retro numbers for Run 1 vs Run 3.
