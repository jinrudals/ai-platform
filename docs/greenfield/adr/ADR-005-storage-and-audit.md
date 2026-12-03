---
version: 1
status: accepted
---

# ADR-005 — Storage and audit: PostgreSQL behind an audit port, fail closed

## Context
All requests must be recorded (V-9), viewable (V-4) and later aggregated for cost (V-12), at large scale (V-8). The audit log stores original request text, so it is itself sensitive. Drivers: V-4, V-8, V-9, V-12, R-M1-4.

## Options
1. PostgreSQL for everything — one system, transactional, easy viewer queries; audit volume will strain it at scale.
2. PostgreSQL plus an audit pipeline (durable queue to object storage or ClickHouse) — scales and decouples audit; more components in the DMZ, heavy for M1.
3. PostgreSQL now, audit writer behind an interface — simple M1, and moving to option 2 does not touch proxy code; the M1 store does not prove scale until the M5 load test.

## Decision
Option 3. Accounts, teams and configuration live in PostgreSQL; the audit writer is a port implemented on PostgreSQL in M1. The audit log stores the original text, encrypted at rest with restricted access, and logs its own reads; this is a known risk because the log becomes a concentration of sensitive data. The proxy fails closed: if the audit record cannot be durably written, the request is rejected. Revisit when audit volume or write latency approaches limits, and in any case before the M5 scale validation.
