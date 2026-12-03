#!/usr/bin/env bash
# Create the dry-run backlog issues from factory/backlog/*.md (first line = title).
set -euo pipefail
cd "$(git rev-parse --show-toplevel)"
for f in factory/backlog/[0-9]*.md; do
  title="$(head -1 "$f" | sed 's/^# *//')"
  labels="$(sed -n 's/^<!-- labels: \(.*\) -->$/\1/p' "$f")"
  args=(--title "$title" --body-file "$f" --label kind:feature --label status:backlog)
  IFS=',' read -r -a extra <<< "${labels:-}"
  for l in "${extra[@]:-}"; do [ -n "$l" ] && args+=(--label "$(echo "$l" | xargs)"); done
  echo "$(gh issue create "${args[@]}")  ← $f"
done
