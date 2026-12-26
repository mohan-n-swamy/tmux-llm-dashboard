#!/usr/bin/env bash
# Offline smoke tests for tmux-llm-dashboard using a temp HOME and state dir.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

# 1. install.sh succeeds when optional nc/npx are missing, writing only to temp HOME
BIN="$TMP/bin"
mkdir -p "$BIN"
for cmd in bash zsh tmux python3 curl chmod mkdir printf dirname uname stat date sed tr wc git awk; do
  p="$(command -v "$cmd" || true)"
  [ -n "$p" ] && ln -sf "$p" "$BIN/$cmd"
done
HOME="$TMP/home-opt" MMS_STATE_DIR="$TMP/state-opt" PATH="$BIN" bash "$ROOT/install.sh" >/dev/null
[ -d "$TMP/state-opt" ] || { echo "FAIL: install.sh did not create state dir" >&2; exit 1; }

# 2. status.sh --all runs twice with cached state and zero stderr (verifies cross-platform stat mtime math)
ERR_FILE="$TMP/status.err"
HOME="$TMP/home-run" MMS_STATE_DIR="$TMP/state-run" zsh "$ROOT/status.sh" --all "$ROOT" >/dev/null 2>"$ERR_FILE"
# Seed cache files so the second run exercises file_mtime() on every cache path
touch "$TMP/state-run/.usage-line.cache" "$TMP/state-run/.glm-quota.cache" \
      "$TMP/state-run/.codex-quota.cache" "$TMP/state-run/.deepseek-balance.cache"
HOME="$TMP/home-run" MMS_STATE_DIR="$TMP/state-run" zsh "$ROOT/status.sh" --all "$ROOT" >/dev/null 2>>"$ERR_FILE"
if [ -s "$ERR_FILE" ]; then
  echo "FAIL: status.sh wrote to stderr:" >&2
  cat "$ERR_FILE" >&2
  exit 1
fi

# 3. demo-preview.sh renders seeded rows cleanly with zero stderr
DEMO_OUT="$TMP/demo.out"
DEMO_ERR="$TMP/demo.err"
bash "$ROOT/helpers/demo-preview.sh" >"$DEMO_OUT" 2>"$DEMO_ERR"
if [ -s "$DEMO_ERR" ]; then
  echo "FAIL: demo-preview.sh wrote to stderr:" >&2
  cat "$DEMO_ERR" >&2
  exit 1
fi
grep -q "7d spend:" "$DEMO_OUT" || { echo "FAIL: demo output missing seeded usage row" >&2; exit 1; }
grep -q "codex(pro):" "$DEMO_OUT" || { echo "FAIL: demo output missing seeded codex row" >&2; exit 1; }

echo "PASS: 3 smoke tests passed"
