---
version: 1
status: accepted
---

# ADR-001 — Proxy build approach: custom gateway

## Context
The platform must carry every LLM request from closed-network machines through the DMZ with redaction, 100% audit, budgets and routing, at the scale of a large enterprise. Drivers: V-1, V-2, V-8, V-9, V-14, R-M1-1.

## Options
1. Adopt LiteLLM Proxy — fastest to a multi-provider MVP with keys, budgets and an admin UI; but custom redaction and strict audit guarantees must be bolted on through hooks, Python may struggle at V-8 scale, and some enterprise features sit behind a paid tier.
2. Custom gateway (Go or Rust) — full control of redaction, audit and scale, and a single static binary suits a closed network; but the most work, since budgets, routing and the UI must all be built.
3. Envoy or an API gateway with an external filter — proven traffic handling; but SSE streaming, token accounting and provider adaptation still have to be written, and operations are heavier.

## Decision
Option 2, a custom gateway. Owning the core is what lets us guarantee redaction and fail-closed audit. Revisit if M1 shows the build cost blocks delivery of M2 to M4.
