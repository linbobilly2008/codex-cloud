#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

if ! command -v tmux >/dev/null 2>&1; then
  echo "[cloud-attach] tmux not found. Install tmux on your cloud host first." >&2
  exit 1
fi

SESSION_NAME="${1:-playground}"

if tmux has-session -t "$SESSION_NAME" 2>/dev/null; then
  tmux attach -t "$SESSION_NAME"
else
  tmux new -s "$SESSION_NAME"
fi
