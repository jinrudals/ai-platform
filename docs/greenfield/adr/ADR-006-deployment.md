---
version: 1
status: accepted
---

# ADR-006 — Deployment: stateless binary, multiple packagings

## Context
The proxy runs in the DMZ and must work from a laptop up to a large cluster. Closed-network clients reach it over an internal HTTPS endpoint; only the DMZ proxy has outbound access, limited by a firewall allowlist of provider domains. Drivers: V-1, V-8, R-M1-1.

## Options
1. Kubernetes in the DMZ only — scale and rolling updates; heavy for M1 and for small installs.
2. Docker Compose or VMs, single node — fastest to run; no scale path.
3. Container images plus Helm, tested locally with Compose or kind — stateless from day one; small packaging effort.

## Decision
A stateless Go binary that is deployable as a standalone process, a container with Docker Compose, and on Kubernetes with a Helm chart. All three are supported targets; PostgreSQL is the only required stateful dependency. This is option 3 widened to include the standalone binary. Revisit if maintaining all packagings slows delivery.
