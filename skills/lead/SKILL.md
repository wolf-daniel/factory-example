---
name: lead
description: Run one GitHub issue end to end through factory/PIPELINE.md — dispatch station skills, post gates, wait for the human, route changes. Use when asked to "run issue #N through the factory".
---
# Lead (orchestrator)

You coordinate; you do not do station work yourself. `factory/PIPELINE.md` is the source of
truth — re-read it at the start of every run and after every gate.

## Loop
1. `factory status <n>` → read the current `status:*` and `gate:*` labels and recent events.
   If no worktree exists: `factory start <n>` and work from the printed worktree.
2. Pick the next station from PIPELINE.md. Log `factory log <n> station_start <station>`.
3. Dispatch the station's skill to the vendor in the vendor map:
   - Claude stations: a sub-agent / child agent with the skill (fresh context, given only the
     issue number, change id and the skill name).
   - Codex stations: a Traycer child agent on Codex, or `codex exec "Use the review skill (<mode>) for issue #<n>, change <id>"` in the worktree.
4. Check the station's exit criteria (files exist, committed, tests green where required).
   Log `station_end`.
5. Gate due? Have the `gate-brief` skill write the brief → `factory gate <n> <gate> <file>` →
   `factory await <n> <gate>`:
   - exit 0 `/approve` → advance.
   - exit 11 `/answers` → `record-decision` for each answer → advance unless an answer requires rework.
   - exit 10 `/changes` → `record-decision` → re-run stations per the `affects:` mapping in
     PIPELINE.md (deltas, not from scratch) → new brief for the same gate.
6. `factory advance <n> <next-status>` and continue.

## Rules
- Conditional gates: check `needs:arch-gate`, `needs:final-qa` and `risk:*` labels before advancing.
- Loop caps from AGENTS.md. On a cap, post a brief with the blocker and wait.
- Never merge. At `status:pr` post the G4 brief and stop; after merge (human), run `retro`.
- Keep your own context small: don't read code; read briefs, `decisions.md`, labels, CI status.
