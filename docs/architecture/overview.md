---
summary: Target architecture of the fixture app — monorepo layout, runtime pieces, data flow, preview model.
read_when: Before designing or implementing anything that touches more than one package.
---
# Architecture overview (fixture app)

> The app exists to exercise the factory. Keep it small and boring.

## Domain (dry run)
Deals (offering memos for properties) move through stages: `sourced → screening → underwriting → offer → closed|dead`.
Users upload a memo; a worker extracts key terms with an LLM; financial metrics (NOI, cap rate)
are computed **in code** in `packages/core`.

## Runtime
| Piece | Tech | Notes |
|-------|------|-------|
| web | React + Vite (`apps/web`) | routes, `/_catalog`, `/_explore/<id>/*` |
| api | Fastify (`apps/api`) | REST; thin over `packages/core`; test-auth in non-prod |
| worker | pg-boss (`apps/worker`) | extraction, digests; thin over `packages/core` |
| db | Postgres 16 + Drizzle (`packages/db`) | migrations + seed fixtures |
| storage | adapter (`packages/core/storage`) | `local` dir in previews; Azure Blob later |
| llm | adapter (`packages/llm`) | `fake` (recorded fixtures, default) · `anthropic` (API key, capped) |

## Rules
- `packages/core` imports nothing from apps, HTTP frameworks or UI. Enforced in CI (dependency check).
- Every LLM call goes through `packages/llm` and is logged to `llm_calls` (model, prompt version, input hash, output, cost, latency).
- Mutations write `audit_log` rows.

## Previews
`infra/compose.preview.yml`, parameterized by `PREVIEW_ID`, `WEB_PORT`, `API_PORT`, `DB_PORT`.
Each preview: own Postgres DB (migrated + seeded), own storage dir, test-auth users, `LLM_PROVIDER=fake`.
Exposed on the host's Tailscale IP. Started/stopped with `factory preview`.
