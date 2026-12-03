---
summary: Phase 1 kickoff prompt — paste into Claude Code to build the walking skeleton (monorepo, previews, test-auth, CI).
read_when: Once, to build the skeleton; later, to check what "Phase 1 done" means.
---
# Phase 1 — walking skeleton (paste into Claude Code from the repo root)

> Built interactively in Claude Code, **not** through the factory. The factory runs on top of this.

```
Read AGENTS.md, factory/PIPELINE.md and docs/architecture/overview.md first.

Build the walking skeleton for this repo. The app is a fixture; keep every feature minimal.
Work in small commits on a branch `phase1-skeleton`. Stop and ask me if anything below
conflicts with the docs.

1. Monorepo: pnpm workspaces + Turborepo, TypeScript strict, ESM, Node 22.
   apps/web (React + Vite + React Router), apps/api (Fastify), apps/worker (pg-boss),
   packages/core, packages/db (Drizzle + drizzle-kit), packages/ui, packages/llm.
   Root scripts: dev, build, lint, typecheck, test, test:golden, e2e, docs:index
   (docs:index = node factory/scripts/build-docs-index.mjs).
2. Domain minimum: `deals` table (id, name, address, stage enum, asking_price, created_at),
   `audit_log`, `llm_calls`. Seed fixtures: ~12 deals across all stages.
   API: GET /deals, GET /deals/:id. Web: a plain /deals list and /deals/:id page.
3. packages/core: one pure function `noi()` and `capRate()` with a golden test
   (packages/core/golden/*.json fixtures + a test that compares exactly). `pnpm test:golden`.
4. packages/ui: tokens (color, space, radius, type) as CSS variables + TS; components
   Button, Badge, Card, Table, PageHeader, EmptyState, Skeleton. Route /_catalog renders them all.
   Add a lint rule (or a simple script in `pnpm lint`) that fails on raw hex colors in apps/.
5. packages/llm: interface `extract(prompt, input) -> json`; providers `fake` (reads recorded
   JSON fixtures by input hash; default) and `anthropic` (env key, hard token cap). Log every
   call to llm_calls.
6. Test-auth: in non-production builds only, POST /auth/test-login {user} sets a session;
   seed users `alice@test` (admin) and `bob@test` (analyst). Production build must not include it.
7. Previews: infra/compose.preview.yml (web, api, worker, postgres, one-shot migrate+seed),
   parameterized by PREVIEW_ID, WEB_PORT, API_PORT, DB_PORT; web binds 0.0.0.0. Verify
   `factory/bin/factory preview up 1-test` works, two previews can run at once
   (ids 1-a and 2-b), and `down` cleans up. LLM_PROVIDER=fake in previews.
8. Tests: Vitest for unit/golden; Playwright for e2e with one test: test-login as bob →
   /deals shows 12 rows → open one → detail shows stage badge. Use roles/test-ids, no sleeps,
   storageState via the test-login API. Run Playwright against a preview stack.
9. CI (.github/workflows/ci.yml): install, typecheck, lint, unit, golden,
   `node factory/scripts/build-docs-index.mjs --check`, then e2e against compose.
   Add a dependency-boundary check: packages/core must not import from apps/*, fastify, react.
10. Docs: update docs/architecture/overview.md if anything differs from plan; every new doc gets
    frontmatter; regenerate docs/INDEX.md. Update the "Commands" section in AGENTS.md.

Definition of done: CI green on a PR; `factory preview up 1-a` and `up 2-b` both reachable
from my phone over Tailscale; /_catalog renders; test-login works; golden test passes.
Then summarize what you built and anything you'd change in AGENTS.md or PIPELINE.md.
```

## After Phase 1
- Merge the skeleton PR yourself.
- Run `openspec init` (if not done) and commit `openspec/`.
- Dry run #1: `factory/backlog/README.md`.
