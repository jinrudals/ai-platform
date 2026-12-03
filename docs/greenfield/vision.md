---
version: 1
status: approved
---

# Vision — ai-platform

## Problem
Developers on a closed (air-gapped) corporate network want to use coding agents such as OpenAI Codex and Anthropic Claude, but end-user machines have no internet access. A proxy in the DMZ is needed. Sensitive internal information must be REDACTED before it leaves for external LLMs, and administrators must be able to log and monitor usage. MCP and Skills need the same kind of controlled path (gateway/proxy). The end goal is to provide the complete environment for using AI at the company.

## Items
- **V-1** Coding agents on closed-network machines can use external LLM providers through an LLM proxy in the DMZ.
- **V-2** Sensitive internal information is REDACTED from outbound requests.
- **V-3** Multiple LLM providers are supported. A self-hosted LLM can be registered as a provider. Subscription-based accounts are supported only where the provider's terms allow it (Claude subscriptions are believed to be prohibited by its terms and are excluded; legal review needed).
- **V-4** An admin UI lets administrators view logging and monitoring.
- **V-5** An MCP gateway exists. Administrators control the MCP catalog; users enable entries individually from the catalog or use those enabled via a group.
- **V-6** Skills can also be proxied/served through a registry, including skills hosted on GitHub. The approach is undecided and will be settled at design time.
- **V-7** The primary users are internal developers (coding agent users); administrators are security/platform staff.
- **V-8** (proposed) Supports tens of thousands of users and thousands of teams (no fixed upper bound; horizontally scalable). Target concurrent active users: ___ (to be confirmed).
- **V-9** (proposed) 100% of requests (LLM and MCP) are recorded in the audit log (zero lost requests; alert on any recording failure).
- **V-10** (proposed) Redaction achieves recall >= 99% on a predefined detection test set (national IDs, API keys, internal identifiers, etc.); the target is adjustable by administrators via policy.
- **V-11** (proposed) Latency added by the proxy, including redaction, is p95 <= 200ms (measured to first streamed token, excluding LLM response time).
- **V-12** (proposed) Administrators can view token usage and cost per user/team/organization (budget visibility). Cost aggregation is within +/-5% of actual provider billing.
- **V-13** (proposed) Budget limits can be set per user/team/organization. At 80% an alert is sent; at 100% the policy chooses between blocking and switching to a lower-tier model.
- **V-14** (proposed) Model switching/routing: the proxy switches model/provider by policy (team, purpose, budget, provider outage) without any change to user machine settings. Automatic failover on provider outage completes within 30 seconds.

## Constraints
Under discussion (tech stack, schedule, budget, and network topology are undecided).

## Non-goals
- Hosting LLMs is not part of this project (registering a self-hosted LLM as a provider is supported).
- Model tuning is excluded.
- No general-employee chatbot UI.

## Changelog
- v1: initial vision.
