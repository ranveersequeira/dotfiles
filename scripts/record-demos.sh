#!/usr/bin/env bash
# Re-render the README demo GIFs with vhs (brew install vhs).
# Recordings use the real shell/tmux/nvim config applied from this repo,
# with an empty shell history and a private tmux socket.
set -euo pipefail

cd "$(dirname "$0")/.."

if ! command -v vhs >/dev/null 2>&1; then
  echo "vhs not found. Install it with: brew install vhs" >&2
  exit 1
fi

for tape in assets/tapes/*.tape; do
  echo "==> Recording ${tape}"
  vhs "$tape"
done

tmux -L vhsdemo kill-server 2>/dev/null || true
echo "Done. GIFs written to assets/."
