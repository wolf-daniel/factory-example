---
summary: The factory's operating model — stations, gates, labels, handoffs, vendor map, change protocol.
read_when: Always, before doing any work on an issue; the lead agent follows it step by step.
---
# Factory pipeline

GitHub is the system of record (issues, labels, PRs). Files in the repo are the memory.
Agents run on the factory host with subscription sign-ins. This file is the orchestrator:
any lead agent, of any vendor, should be able to run an issue end to end by following it.

## Stations

| # | Station | Status label | Skill | Vendor | Output | Exit |
|---|---------|--------------|-------|--------|--------|------|
| 0 | Backlog | `status:backlog` | — | human | issue | human sets `status:ready` |
| 1 | Spec | `status:spec` | `pm-spec` | Claude | `openspec/changes/<id>/` proposal, spec deltas, tasks, context, decisions; risk labels | **G1** |
| 2 | Architecture | `status:spec` | `architect` | Claude (+ Codex second opinion if G1b) | `design.md`, ADR candidates | **G1b** if triggered, else continue |
| 3 | Shape | `status:shape` | `ui-shape`, `implement` (shape mode) | Claude | real UI on fixtures, thin slice, draft PR, preview | **G2** |
| 4 | Wrap-up | `status:wrap-up` | `wrap-up`, `implement` (full mode) | Claude | backend, final UI states, all tests, docs, OpenSpec archive | reviews |
| 5 | Review | `status:review` | `review` (code + security) | **Codex** | `review.md` findings; Claude fixes (max 2 rounds) | **G3** if triggered, else PR ready |
| 6 | Merge | `status:pr` | — | human | merged PR | **G4** |
| 7 | Improve | `status:done` | `retro` | Claude | `factory/retros/<id>.md`, friction ledger | weekly roll-up |

`<id>` = `<issue-number>-<slug>`, e.g. `12-deals-by-stage`. Branch `fx/<id>`, worktree
`../<repo>.worktrees/<id>`.

## Gates

**Always:** G1 Spec (includes architecture summary), G2 UX/QA on preview, G4 Merge.

**Conditional:**
- **G1b Architecture** — when any is true: new core entity or schema change to existing data;
  new external integration; new runtime dependency; auth/security boundary change; ADR candidate.
  Label: `needs:arch-gate`.
- **G3 Final QA** — when behavior or visuals changed beyond what was approved at G2
  (visual snapshot diff on approved screens, new user-facing flow, or a decision recorded after G2).

**Risk gates (any station, block until approved):**
`risk:golden` (golden expected values change) · `risk:migration` (touches existing data) ·
`risk:prompt` (analysis prompt/model change) · `risk:security` (high/critical finding) ·
`risk:dependency` (new runtime dependency).

## Labels (state machine)
- Status (exactly one): `status:backlog|ready|spec|shape|wrap-up|review|pr|done`
- Gate (at most one): `gate:spec|arch|preview|final|merge` + `needs:human` while waiting
- Conditional: `needs:arch-gate`, `needs:final-qa`
- Risk: `risk:golden|migration|prompt|security|dependency`
- Kind: `kind:feature|human-task|factory`
- Blocked: `blocked:human-task`
Run `factory/scripts/labels.sh` to create them.

## Gate protocol
1. Station finishes → agent writes a brief from `factory/templates/gate-brief.md`
   (skill `gate-brief`) → `factory gate <issue> <gate> <brief.md>` posts it and sets labels.
2. Lead waits: `factory await <issue> <gate>` (polls for the repo owner's reply).
3. Human replies **on the issue** (works from GitHub Mobile):
   - `/approve` — advance.
   - `/answers 1B 2A 3 later` — answers to the numbered open decisions; treated as approve
     unless an answer requires rework.
   - `/changes <free text>` — rework requested.
4. Answers and changes go through `record-decision` **before** any rework.
5. Lead advances with `factory advance <issue> <next-status>`.

## Mid-flow change protocol
1. A human request (issue comment, gate reply or chat with an agent) is recorded as a
   decision `D-n` with `affects:` tags (skill `record-decision`).
2. The lead re-runs stations by tag, in order, as deltas (not from scratch):
   `spec` → pm-spec · `architecture|data|api` → architect then implement ·
   `ui` → ui-shape · `tests` → wrap-up tests.
3. A decision recorded after G2 sets `needs:final-qa`.
4. Decisions with `ADR: yes` become ADRs during wrap-up.

## Handoff contract (every station)
- Inputs: the issue, `context.md`, `decisions.md`, plus whatever `context.md` points to.
- Outputs: committed files on the change branch + one issue comment summarizing what was done,
  what was decided, and what is next.
- Log: `factory log <issue> station_end <station>` (start/end events feed the retro).

## Vendor map (subscriptions only; no API keys for agents)
| Role | Default | Why |
|------|---------|-----|
| Lead, spec, architecture, UI, implement, wrap-up, retro | Claude Code (Max) | workhorse quota |
| Code review, security review, architecture second opinion, drift audit | Codex (Plus) | independent reviewer; Plus quota is small, keep it to reviews |
How to invoke Codex from a Claude-led run: a Traycer child agent on Codex, or headless
`codex exec "<prompt>"` from the worktree.

## Limits
- WIP: max 3 issues in `status:shape` or later at once.
- Loop caps: 2 review→fix rounds, 2 retries per failing step; then escalate (gate brief).
- Human tasks: create with `factory human-task`; the change is `blocked:human-task` until
  `factory verify <task-issue>` passes.

## Previews
`factory preview up <id>` starts an isolated compose stack (own ports, DB, storage, seeded
fixtures, test-auth) reachable over Tailscale. `down` removes it. Previews never use real
auth or real data. (Implemented in Phase 1; see docs/factory/KICKOFF-phase1.md.)
