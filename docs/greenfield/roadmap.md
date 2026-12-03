---
version: 1
status: approved
inputs: [vision]
---

# Roadmap — ai-platform

## M1 — MVP: Codex CLI and GitHub Copilot CLI on a closed-network machine call OpenAI models through the DMZ proxy, redacted and audit-logged
Entry: vision approved. Exit: from a machine with no direct internet access, both Codex CLI and GitHub Copilot CLI (pointed at the proxy) complete a coding task against an OpenAI model; a seeded secret in the prompt reaches OpenAI redacted; every request appears in the audit log; the redaction recall (V-10) and added-latency p95 (V-11) are measured on a test set.

- **R-M1-1** LLM proxy in the DMZ exposing the OpenAI-compatible API (including streaming) used by both tools; refs: V-1
- **R-M1-2** OpenAI as the first provider, authenticated with an API key held only in the proxy; refs: V-3
- **R-M1-3** Rule-based redaction of outbound requests (secrets, national IDs, internal identifiers) with a measured test set; refs: V-2, V-10
- **R-M1-4** Audit log of every request plus a minimal log viewer; refs: V-9, V-4
- **R-M1-5** Latency measurement of proxy overhead (redaction included); refs: V-11
- **R-M1-6** Identify each caller (user/team) on every request; refs: V-7

## M2 — Admin visibility and budgets
Entry: M1 exit met. Exit: an administrator sees token usage and cost per user/team/org in the UI, and a team limit triggers an alert at 80% and the chosen action at 100%.

- **R-M2-1** Admin UI for logging and monitoring; refs: V-4
- **R-M2-2** Usage and cost aggregation per user/team/org, reconciled with provider billing; refs: V-12
- **R-M2-3** Budget limits with alert and block or downgrade policy; refs: V-13

## M3 — MCP gateway
Entry: M2 exit met. Exit: an administrator curates an MCP catalog; a user enables an entry individually and another via a group; calls are audit-logged.

- **R-M3-1** MCP gateway proxying MCP servers; refs: V-5, V-9
- **R-M3-2** Admin-managed MCP catalog with per-user and per-group enable; refs: V-5

## M4 — More providers and routing
Entry: M3 exit met. Exit: a request is routed by policy to a different provider without client changes, and a simulated provider outage fails over within 30 seconds.

- **R-M4-1** Anthropic provider and Claude Code support; refs: V-3, V-1
- **R-M4-2** Self-hosted OpenAI-compatible LLM as a registered provider; refs: V-3
- **R-M4-3** Policy-based model/provider switching and automatic failover; refs: V-14
- **R-M4-4** Subscription-account support only where provider terms allow (legal review first); refs: V-3

## M5 — Skills and scale
Entry: M4 exit met. Exit: approved skills (including GitHub-hosted) are served from an internal registry, and a load test shows the platform meeting the agreed concurrent-user target.

- **R-M5-1** Skill registry/proxy including GitHub-hosted skills (approach decided in architecture); refs: V-6
- **R-M5-2** Scale validation and horizontal scaling to the target user/team counts; refs: V-8

## Excluded (post-MVP)
- Anthropic and other providers — M1 verifies the flow with one provider; more are added in M4.
- MCP gateway — not needed for the LLM proxy flow.
- Skill registry — not needed for the LLM proxy flow.
- Budgets, routing, failover — need usage data and multiple providers first.
- Full admin UI — M1 needs only a minimal log viewer.
- Subscription accounts — need legal review and are not required for M1.

## Changelog
- v1: initial roadmap.
