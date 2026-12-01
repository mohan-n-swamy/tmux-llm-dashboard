# 2026 Multi-Subscription LLM Quota Pacing Research

## 1. Multi-Pool Pacing Across Coding Subscriptions

With 2026 coding workflows spanning rolling 5-hour windows + 7-day caps (Claude Max), daily family pools (Gemini Ultra / Antigravity), and token-metered APIs (DeepSeek, GLM), pacing work across subscriptions prevents mid-task context switches. Unlike single-tool statuslines (`ccusage`), `tmux-llm-dashboard` unifies subscription windows, prepaid balances, git state, and remote host probes inside one zero-latency terminal pane.

## 2. Non-Blocking Terminal Design

- **Strict Read/Refresh Split:** Paint reads local files in `<15ms`; expired caches trigger a detached background job guarded by directory locks and global retry backoff.
- **Zero-Credential Preview (`helpers/demo-preview.sh`):** Lets new adopters inspect layout and ANSI palette before wiring provider credentials.
