#!/usr/bin/env bash
# Expose skills/ (Agent Skills format) to Claude Code (.claude/skills) and Codex (.agents/skills).
# skills/ is the canonical copy; later it moves to your playbook repo and these become links to it.
set -euo pipefail
cd "$(git rev-parse --show-toplevel)"
for d in .claude .agents; do
  mkdir -p "$d"
  if [ -e "$d/skills" ] && [ ! -L "$d/skills" ]; then echo "skip $d/skills (exists, not a link)"; continue; fi
  ln -sfn ../skills "$d/skills" && echo "linked $d/skills -> ../skills"
done
