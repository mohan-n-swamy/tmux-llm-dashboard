#!/usr/bin/env bash
# Zero-credential demo seeding synthetic quota caches in a temp state dir and rendering status.sh --all
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TMP_STATE="$(mktemp -d)"
trap 'rm -rf "$TMP_STATE"' EXIT
NOW="$(date +%s)"
printf '%s\t34\t61\n' "$NOW" > "$TMP_STATE/.anthropic-rate-limits.cache"
printf '7d spend: $18.40 · cache hit 84%%\n' > "$TMP_STATE/.usage-line.cache"
printf 'codex(pro): 78%% left\n' > "$TMP_STATE/.codex-quota.cache"
printf 'glm(coding): 91%% left\n' > "$TMP_STATE/.glm-quota.cache"
printf 'deepseek: $14.20 bal\n' > "$TMP_STATE/.deepseek-balance.cache"
MMS_STATE_DIR="$TMP_STATE" zsh "$ROOT/status.sh" --all "$ROOT"
