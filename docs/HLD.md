# High-Level Design (HLD) — tmux-llm-dashboard — Multi-Provider LLM Quota & Headroom Tmux Pane

A fast, zero-daemon `zsh`/`bash` tmux dashboard that displays live subscription quota headroom, prepaid API balances, 7-day token spend, git branch state, and SSH/TCP host probes across Claude, Gemini, Codex, GLM, and DeepSeek without blocking terminal repaints.

## 1. System Topology

```mermaid
flowchart LR
    Tmux["tmux --watch pane"] --> Status["status.sh (<15ms read)"]
    Status --> Cache["MMS_STATE_DIR/*.cache"]
    Status -.->|"async if >300s"| Helpers["helpers/*-quota.sh"]
    Helpers --> Cache
```

## 2. Architectural Decisions and Rejected Alternatives

| Decision | Why It Holds | Rejected Alternative |
|---|---|---|
| Decouple paint from network refresh | Guarantees instant tmux redraws even when an upstream billing API is down or slow. | Synchronous `curl` inside `status-right` |
| Plain tab/line cache files in `~/.local/state` | Any external hook (such as Claude Code statusline JSON) can write quota updates without IPC daemons. | Background SQLite/Redis server |

## 3. Data Flow and Failure Boundaries

1. **Configuration Boundary:** Startup validates `.env` variables and declarative config schemas before accepting traffic or running scheduled jobs.
2. **Adapter Boundary:** External services (databases, chat channels, HRMS, warehouses, or LLM providers) sit behind explicit adapter modules so failures stay isolated and testable with local mocks.
3. **Observability and Audit:** State transitions and job executions emit structured logs and deterministic status records rather than mutating state silently.

## 4. Scaling Notes

- **1x to 10x load:** Single-node Docker Compose or process supervisor handles standard team workloads with indexed database queries and bounded worker concurrency.
- **First bottleneck at 10x+:** High-frequency webhook or batch ingestion queues; mitigate by separating the stateless HTTP receiver from background worker processes sharing Redis or PostgreSQL locks.
