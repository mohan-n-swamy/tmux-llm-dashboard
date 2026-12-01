# AGENTS.md — tmux-llm-dashboard — Multi-Provider LLM Quota & Headroom Tmux Pane

Read this file first before modifying `tmux-llm-dashboard`.

## Purpose

A fast, zero-daemon `zsh`/`bash` tmux dashboard that displays live subscription quota headroom, prepaid API balances, 7-day token spend, git branch state, and SSH/TCP host probes across Claude, Gemini, Codex, GLM, and DeepSeek without blocking terminal repaints.

## Commands

```bash
brew install mohan-n-swamy/tap/tmux-llm-dashboard
bash helpers/demo-preview.sh
./install.sh
```

## Module Map

  - `status.sh`: Nine-row zsh renderer, pane tracker, staleness badge calculator, and lock manager
  - `helpers/`: Provider-specific quota/balance refreshers plus `demo-preview.sh`
  - `install.sh`: Tmux keybinding and helper setup script

## Invariants

1. Keep all organization names, credentials, domains, and thresholds in `.env` or external config files. Never hardcode company names, host IPs, or secrets in source files.
2. Deterministic business logic belongs in code and lookup tables, not inside LLM prompts.
3. Update `docs/HLD.md`, `docs/LLD.md`, and `.env.example` in the same commit whenever an interface or environment variable changes.
4. Run the repository smoke check and secret scan before opening a pull request.
