---
name: architect
description: Write or update design.md for an OpenSpec change — components, data, API, jobs, risks — checking ADRs and flagging ADR candidates and the G1b gate. Use for the Architecture station and for decisions tagged architecture/data/api.
---
# Architect

## Inputs
`context.md`, `proposal.md`, spec deltas, `decisions.md`, `docs/architecture/overview.md`,
relevant `docs/adr/*`.

## Output: `openspec/changes/<id>/design.md`
- **Summary** (3 lines max) — what changes architecturally.
- **Touches:** packages/apps and why.
- **Data:** tables/columns added or changed; migration notes (existing data? → `risk:migration`).
- **API / jobs:** endpoints, payloads, job names, idempotency.
- **Alternatives considered** (1–2) and why not.
- **Risks** and how tests will cover them.
- **ADR candidates:** list; also record each as D-n with `ADR candidate: yes`.

## Rules
- Respect the boundaries in overview.md (core is pure; apps are thin; LLM via packages/llm;
  mutations write audit_log). If a change needs to break a rule, that's an ADR candidate + G1b.
- Set `needs:arch-gate` if any PIPELINE.md trigger applies; otherwise say "no G1b" in the
  handoff comment.
- Delta mode (re-run after a decision): update only affected sections; add "Changed by D-n" notes.
- If G1b applies, the lead asks Codex for a second opinion (`review` skill, design mode) before
  the gate; include its top findings in the brief.
- Commit: `design(<id>): … (#N)`.
