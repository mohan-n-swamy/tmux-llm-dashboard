#!/usr/bin/env bash
# Zero-credential demo seeding synthetic quota caches in a temp state dir and rendering status.sh --all
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TMP_STATE="$(mktemp -d)"
trap 'rm -rf "$TMP_STATE"' EXIT
NOW="$(date +%s)"
printf '%s\t34\t61\n' "$NOW" > "$TMP_STATE/.anthropic-rate-limits.cache"
for pair in \
  ".usage-line|7d spend: \$18.40 · cache hit 84%" \
  ".codex-quota|codex(pro): 78% left" \
  ".glm-quota|glm(coding): 91% left" \
  ".deepseek-balance|deepseek: \$14.20 bal"; do
  base="${pair%%|*}"
  text="${pair#*|}"
  printf '%s\n' "$text" > "$TMP_STATE/${base}.cache"
  printf '%s\n' "$text" > "$TMP_STATE/${base}.render"
done
HOME="$TMP_STATE" MMS_STATE_DIR="$TMP_STATE" zsh "$ROOT/status.sh" --all "$ROOT"
