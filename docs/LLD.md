# Low-Level Design (LLD) & Operations Runbook — tmux-llm-dashboard — Multi-Provider LLM Quota & Headroom Tmux Pane

This document defines the module responsibilities, environment contract, and operational procedures for `tmux-llm-dashboard`.

## 1. Module and File Inventory

| Path | Responsibility |
|---|---|
| `status.sh` | Nine-row zsh renderer, pane tracker, staleness badge calculator, and lock manager |
| `helpers/` | Provider-specific quota/balance refreshers plus `demo-preview.sh` |
| `install.sh` | Tmux keybinding and helper setup script |

## 2. Environment Variable Contract

| Variable | Default / Example | Required | Description |
|---|---|---|---|
| `MMS_STATE_DIR` | `~/.local/state/tmux-llm-dashboard` | Yes | Directory storing cached row values and refresh locks |
| `MMS_HOSTS` | `worker:127.0.0.1:22` | Yes | Space-separated `label:host:port` entries for TCP reachability probes |
| `MMS_TZ` | `UTC` | Yes | IANA timezone for the dashboard clock row |

## 3. Extension Recipe

1. Add a new 15-line script in `helpers/<provider>-quota.sh` writing a single line to `$MMS_STATE_DIR/.<provider>.cache` and register it in `refresh_caches()`.

## 4. Operations Runbook

### 1. Preview rendered dashboard without live keys

```bash
bash helpers/demo-preview.sh
```

### 2. Force asynchronous cache refresh

```bash
zsh status.sh --refresh
```
