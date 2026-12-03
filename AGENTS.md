# AGENTS.md

This repo is a sandbox for an agent software factory. The app (a lite deal-intake
tool for real-estate investors) is a test fixture; the factory is what we're building.
These rules apply to every agent and every vendor (Claude Code, Codex, others).

## Start here
1. `docs/INDEX.md` — one line per doc: what it is and when to read it. Open only what you need.
2. `factory/PIPELINE.md` — stations, gates, labels, handoffs. Know which station you are in.
3. If you work on a change: `openspec/changes/<id>/context.md` is your reading list,
   `decisions.md` is the decision log. Read both first.

## Ground rules
1. **Files over chat.** A decision exists only once it is in `decisions.md` (skill: `record-decision`).
   Never act on something agreed only in chat; write it down first, then act.
2. **Re-plan from files.** If `proposal.md`, `design.md` or `decisions.md` changed, re-read them.
3. **Stay in your station.** Do the job of the skill you were invoked with, hand off through
   files plus an issue comment, then stop.
4. **Numbers come from code.** Financial math lives in `packages/core` with golden tests.
   LLMs extract and explain; they never compute figures.
5. **Golden values are sacred.** Never change expected values in `**/golden/**` unless the issue
   has `risk:golden` and the human approved it at a gate.
6. **Never merge, never push to `main`.** Work on the change branch in its worktree.
7. **Keep docs true.** Behavior change ⇒ OpenSpec delta. New/changed doc ⇒ frontmatter
   (`summary`, `read_when`) and regenerate the index: `node factory/scripts/build-docs-index.mjs`.
8. **Loop caps.** Max 2 review→fix rounds per gate, max 2 retries of a failing step. Then stop and
   escalate to the human with a gate brief.
9. **Leave a trail.** Use `factory` (factory/bin/factory) for start/gate/await/advance — it logs
   events to `factory/runs/<issue>.jsonl`, which the retro reads.

## Repo layout (target, after Phase 1)
```
apps/web        React + Vite UI (routes, /_catalog, /_explore/<id>/*)
apps/api        Fastify HTTP API (thin wrapper over packages/core)
apps/worker     pg-boss jobs (thin wrapper over packages/core)
packages/core   business logic, pure functions, golden tests
packages/db     Drizzle schema, migrations, seed
packages/ui     design tokens + components (single source of truth for UI)
packages/llm    LLM provider interface: `fake` (recorded) and `anthropic`
infra/          compose files for local previews
openspec/       living specs (specs/) and in-flight changes (changes/)
factory/        pipeline, templates, helper CLI, run logs, retros, friction ledger
skills/         agent skills (Agent Skills format), linked into .claude/ and .agents/
docs/           architecture, ADRs, UI patterns, factory docs
```

## Conventions
- TypeScript strict. ESM. No `any` without a comment explaining why.
- Business logic never imports HTTP, DB drivers or UI. Apps are thin wrappers.
- UI: compose from `packages/ui`; tokens only (no raw hex, px or font values in apps).
- Tests: Playwright selectors by role or `data-testid`; no sleeps; log in through the
  test-auth endpoint; seed data via fixtures, never real data.
- Commits: conventional (`feat(deals): … (#12)`), small, one concern each.

## Commands (available after Phase 1)
`pnpm i` · `pnpm dev` · `pnpm test` · `pnpm test:golden` · `pnpm e2e` · `pnpm lint` ·
`pnpm docs:index` · `factory preview up|down|url <id>`
