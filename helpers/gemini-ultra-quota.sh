#!/usr/bin/env bash
# Optional helper reading Gemini / Antigravity daily quota cache ($MMS_STATE_DIR/.gemini-quota.cache)
set -euo pipefail
STATE_DIR="${MMS_STATE_DIR:-$HOME/.local/state/tmux-llm-dashboard}"
CACHE="$STATE_DIR/.gemini-quota.cache"
if [[ -s "$CACHE" ]]; then
  cat "$CACHE"
else
  printf 'gemini(ultra): ready\n'
fi
