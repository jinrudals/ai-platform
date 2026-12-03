---
version: 1
status: accepted
---

# ADR-004 — Identity and auth: built-in accounts and teams, issued tokens

## Context
Every request must be attributed to a user and team for audit, budgets and later MCP groups. The company IdP is not yet a dependency. Drivers: V-7, V-9, V-12, V-13, R-M1-6.

## Options
1. Corporate SSO/OIDC with issued per-user proxy tokens — ties to company identity and groups; needs an OIDC integration up front.
2. Admin-issued static API keys — simplest; weak revocation and rotation, no automatic team mapping, not credible at tens of thousands of users.
3. mTLS client certificates — strong machine identity; awkward for Codex CLI and Copilot CLI, and identifies machines rather than people.

## Decision
Option 1's token model with a simpler M1 source of identity: the platform keeps its own accounts and teams, and issues per-user tokens that clients send as a bearer API key. The identity provider is a pluggable port, so SSO/OIDC can be added later without changing the token model or the audit schema. Revisit when an IdP integration is requested or when account volume makes manual management impractical.
