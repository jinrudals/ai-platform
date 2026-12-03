---
version: 1
status: accepted
---

# ADR-002 — Language and runtime: Go

## Context
The gateway is I/O-heavy (SSE streaming) with a CPU-sensitive redaction path and a p95 latency budget. Drivers: V-8, V-10, V-11, R-M1-1, R-M1-3.

## Options
1. Go — strong fit for proxies and streaming, mature HTTP/gRPC ecosystem, easy hiring and operations, static binary; GC pauses are small, ML/redaction libraries are thinner.
2. Rust — best tail latency and memory profile; slower to develop, steeper learning curve, smaller pool of engineers.
3. TypeScript (Node) — fastest to build and shares code with a UI; weakest at high-concurrency streaming and CPU-heavy redaction, so riskiest for V-8 and V-11.

## Decision
Go. It meets the latency and scale goals with lower build cost than Rust. The admin UI is a separate application and may use TypeScript. Revisit if the p95 target in V-11 cannot be met in Go.
