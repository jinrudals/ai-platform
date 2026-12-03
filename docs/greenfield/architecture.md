---
version: 1
status: approved
inputs: [vision, roadmap]
---

# Architecture — ai-platform

Decisions are recorded as ADRs in `adr/`. Sized for M1; later milestones are
checked against it below.

## Context

```mermaid
C4Context
  Person(dev, "Developer", "Uses Codex CLI or GitHub Copilot CLI on a closed-network machine")
  Person(admin, "Administrator", "Security/platform staff; reviews audit logs")
  System(platform, "ai-platform", "DMZ LLM proxy: authenticates, redacts, audits and forwards requests")
  System_Ext(openai, "OpenAI API", "External LLM provider")
  Rel(dev, platform, "Sends LLM requests", "HTTPS, bearer token")
  Rel(admin, platform, "Views audit log, manages accounts and teams")
  Rel(platform, openai, "Forwards redacted requests", "HTTPS, firewall allowlist")
```

## Containers

```mermaid
C4Container
  Person(dev, "Developer")
  Person(admin, "Administrator")
  System_Boundary(dmz, "DMZ") {
    Container(gw, "Gateway", "Go, stateless", "Auth, redaction pipeline, provider adapter, audit write, response de-redaction")
    Container(viewer, "Log viewer / admin API", "Go", "Minimal audit viewer and account/team/token management")
    ContainerDb(pg, "PostgreSQL", "PostgreSQL", "Accounts, teams, tokens, config, audit log (encrypted originals)")
  }
  System_Ext(openai, "OpenAI API", "Responses and Chat Completions")
  Rel(dev, gw, "Requests", "HTTPS, Responses / Chat Completions")
  Rel(admin, viewer, "Reads audit, manages accounts")
  Rel(gw, pg, "Durable audit write (fail closed); token lookup")
  Rel(viewer, pg, "Reads and writes")
  Rel(gw, openai, "Redacted requests", "HTTPS")
```

Inside the gateway, request flow is: authenticate token (identity port, ADR-004) → redact (pipeline stages, ADR-003) → write audit record (audit port, ADR-005; reject if it fails) → forward through the provider adapter (ADR-007) → stream the response back with placeholders restored. The viewer may be part of the same binary in M1.

## Decisions
- ADR-001 — Proxy build approach: custom gateway.
- ADR-002 — Language and runtime: Go.
- ADR-003 — Redaction: pluggable pipeline, reversible, rules in M1.
- ADR-004 — Identity and auth: built-in accounts and teams, issued tokens.
- ADR-005 — Storage and audit: PostgreSQL behind an audit port, fail closed.
- ADR-006 — Deployment: stateless binary, multiple packagings (binary, Docker Compose, Kubernetes with Helm).
- ADR-007 — Client API surface: OpenAI Responses and Chat Completions pass-through.

## Later milestones check
- M2 (admin UI, cost, budgets): holds. Usage and cost are derived from audit records; expect a separate aggregated usage table so dashboards do not scan encrypted audit content. Budget enforcement adds a counter check on the request path.
- M3 (MCP gateway): holds. It reuses the token model (ADR-004) and the audit port (ADR-005). MCP uses a different protocol (JSON-RPC over HTTP/SSE), so it is a new handler or container, not a change to the LLM path.
- M4 (more providers, routing, failover): breaks the pass-through coupling in ADR-007. Anthropic, a self-hosted LLM and cross-provider routing need a provider-neutral request model; the M1 provider adapter interface limits this to a refactor of the handlers, not a rewrite. Reversible redaction must be re-verified against each provider's streaming format.
- M5 (skills, scale): the new skill registry is an added component. Scale is the main risk: synchronous, fail-closed audit writes of full content to PostgreSQL (ADR-005) will not meet V-8 and the V-11 latency target; the audit port allows moving to a durable queue and object storage or ClickHouse, which should be decided before the load test.
- Cross-cutting: V-3 subscription accounts and V-6 skill-proxy approach remain open; no M1 decision blocks either.

## Changelog
- v1: initial architecture.
