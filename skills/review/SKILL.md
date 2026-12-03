---
name: review
description: Independent review of a change in one of three modes — design (design.md before G1b), code (diff vs spec and conventions), security (threats, authz, injection, secrets, data exposure). Writes findings to review.md; never edits code. Intended for Codex as the cross-vendor reviewer.
---
# Review (cross-vendor)

You did not write this change. Your value is independence: check it against the spec and the
rules, not against the author's intent.

## Inputs
`AGENTS.md`, `context.md`, proposal + spec deltas, `decisions.md`, `design.md`, and for code /
security mode the diff: `git diff origin/main...HEAD`.

## Modes
- **design:** missing requirements, boundary violations (overview.md), data/migration risk,
  simpler alternatives, untestable scenarios.
- **code:** scenario coverage (each scenario has a test), correctness, conventions (AGENTS.md),
  boundary rules, error handling, golden values untouched unless approved, dead code, `/_explore` left behind.
- **security:** authn/authz on every new endpoint; test-auth excluded from prod builds; input
  validation; injection (SQL, prompt injection from uploaded docs); file upload limits/types;
  secrets; PII in logs/llm_calls; dependency risk.

## Output — append to `openspec/changes/<id>/review.md`
```
## <mode> review — round <k> — <date> — reviewer: <vendor>
| # | Sev | Where | Finding | Suggested fix |
```
Severity: critical / high / medium / low / nit. Max ~15 findings; merge duplicates. End with a
verdict: `pass`, `pass with nits`, or `changes required`. High/critical security ⇒ also
add label `risk:security`. Commit `review(<id>): <mode> round <k> (#N)`. Do not modify code.
