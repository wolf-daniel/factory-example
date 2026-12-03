---
summary: ADR-0002 — the factory's operating model; GitHub as record, repo files as memory, subscription-run agents, Claude workhorse + Codex reviewer.
read_when: When questioning why the pipeline works the way it does, or proposing a structural factory change.
---
# ADR-0002: Factory operating model

- **Status:** accepted · **Date:** 2026-12-03

## Decision
- **System of record:** GitHub issues/labels/PRs. Label state machine in `factory/PIPELINE.md`.
- **Memory:** repo files — OpenSpec (living specs + per-change folders), `decisions.md`, ADRs,
  `docs/INDEX.md`. Chat is never the source of truth.
- **Orchestration:** `factory/PIPELINE.md` followed by a lead agent (Traycer Task or a plain
  Claude Code session). Deterministic steps in `factory/bin/factory`. No orchestrator code.
- **Execution:** agents run on the factory host with subscription sign-ins (Claude Code Max,
  Codex ChatGPT). No API keys for agents.
- **Vendors:** Claude = workhorse; Codex = independent reviewer (code, security, design second
  opinion). Skills use the vendor-neutral Agent Skills format.
- **Gates:** G1 spec, G2 preview, G4 merge always; G1b/G3 conditional; risk gates by label.
- **Improve loop:** retro per merged issue; friction ledger; recurring friction → `kind:factory` issue.

## Consequences
- Vendor swap = change the vendor map and invoke a different CLI; contracts stay.
- Unattended runs depend on the factory host being up.
- Codex Plus quota limits review throughput; WIP capped at 3.
