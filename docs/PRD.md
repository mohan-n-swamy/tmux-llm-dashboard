# Product Requirements Document — tmux-llm-dashboard — Multi-Provider LLM Quota & Headroom Tmux Pane

A fast, zero-daemon `zsh`/`bash` tmux dashboard that displays live subscription quota headroom, prepaid API balances, 7-day token spend, git branch state, and SSH/TCP host probes across Claude, Gemini, Codex, GLM, and DeepSeek without blocking terminal repaints.

## 1. Problem

Engineers running multiple AI coding subscriptions hit 5-hour or weekly quota walls mid-refactor because usage sits buried across four separate billing web pages, while naive statusbar scripts curl APIs synchronously and freeze tmux. `tmux-llm-dashboard` renders instantaneously from tiny state files and refreshes stale providers asynchronously behind lockfiles.

## 2. Users and Jobs-to-be-Done

| Persona | Job-to-be-Done |
|---|---|
| Terminal / Tmux AI Developer | See remaining 5-hour and weekly quota headroom at a glance before starting a heavy multi-file build. |
| Multi-Host Operator | Monitor remote worker node reachability (`MMS_HOSTS`) alongside LLM balances in a compact 9-row side pane. |

## 3. Core Capabilities

- Sub-15ms cached rendering (`status.sh --all` / `--watch <pane>`) with Gruvbox truecolor ANSI formatting.
- Global refresh-attempt backoff and stale-lock reclamation (`LOCK_STALE_AFTER=120s`) preventing background curl stampedes.
- Modular provider helpers (`helpers/codex-quota.sh`, `gemini-ultra-quota.sh`, `glm-quota.sh`, `deepseek-balance.sh`, `usage-line.sh`).
- Zero-credential terminal preview via `bash helpers/demo-preview.sh`.

## 4. Configurable Inputs

Adopters configure the system for their own organization without editing core application logic:

| Variable | Default / Example | Purpose |
|---|---|---|
| `MMS_STATE_DIR` | `~/.local/state/tmux-llm-dashboard` | Directory storing cached row values and refresh locks |
| `MMS_HOSTS` | `worker:127.0.0.1:22` | Space-separated `label:host:port` entries for TCP reachability probes |
| `MMS_TZ` | `UTC` | IANA timezone for the dashboard clock row |

## 5. Phasing and Stability Exit Criteria

1. **Phase 1 (Local Synthetic Run):** Clone the repository, copy `.env.example` to `.env`, and run the quickstart commands against synthetic seed data. Exit criterion: smoke checks pass with zero external credentials.
2. **Phase 2 (Read-Only Shadow Wiring):** Connect read-only credentials or webhook listeners in shadow/dry-run mode. Exit criterion: 100 consecutive events or queries reconcile cleanly against source records.
3. **Phase 3 (Production Cutover):** Enable live writes, alerts, or routing behind bounded retry and idempotency guards.

## 6. Non-Goals

- Shipping organization-specific business rules hardcoded in application source.
- Storing credentials, personal customer records, or tenant URLs inside version control.
- Replacing deterministic validation or arithmetic with unconstrained model prompts.
