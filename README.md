# factory-example

A dry-run sandbox for an **agent software factory**. The app is a test fixture
(a lite real-estate deal-intake tool, loosely inspired by the QP platform).
**The factory is the product.**

- How agents work here: [AGENTS.md](AGENTS.md)
- How work flows (stations, gates, labels): [factory/PIPELINE.md](factory/PIPELINE.md)
- Map of all docs: [docs/INDEX.md](docs/INDEX.md)
- Build the walking skeleton (Phase 1): [docs/factory/KICKOFF-phase1.md](docs/factory/KICKOFF-phase1.md)

## One-time setup

```bash
gh auth login
bash factory/scripts/labels.sh          # create the label state machine
bash factory/scripts/link-skills.sh     # expose skills/ to Claude Code and Codex
npm i -g @fission-ai/openspec && openspec init   # pick Claude Code + Codex when asked
bash factory/scripts/seed-backlog.sh    # create the 5 dry-run issues
export PATH="$PWD/factory/bin:$PATH"    # `factory` helper on your PATH
```

## Vendors and billing

Agents run on this machine with subscription sign-ins only (Claude Code on Max,
Codex on ChatGPT). No API keys for agents. The *app's* own LLM calls default to a
recorded fake provider; a capped API key is optional for real evals.
