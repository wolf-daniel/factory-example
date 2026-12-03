---
summary: ADR-0001 — we record significant architecture decisions as numbered ADRs in docs/adr.
read_when: Before writing a new ADR, to follow the format.
---
# ADR-0001: Record architecture decisions

- **Status:** accepted · **Date:** 2026-12-03

## Context
Agents lose context between sessions; decisions that live only in chat get re-litigated or drift.

## Decision
Cross-cutting decisions get an ADR `docs/adr/NNNN-<slug>.md` with: Status, Date, Context,
Decision, Consequences, Source (the change id and `D-n` it came from). Change-local decisions
stay in `openspec/changes/<id>/decisions.md`; those flagged `ADR candidate: yes` are promoted
here during wrap-up. ADRs are never edited after acceptance — they are superseded.

## Consequences
`docs/INDEX.md` lists every ADR; the `architect` skill must read relevant ADRs before designing.
