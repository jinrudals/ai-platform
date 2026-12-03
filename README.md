# ai-platform

An enterprise environment for using AI on closed corporate networks. A proxy in the DMZ lets coding agents such as Codex CLI and GitHub Copilot CLI reach external LLM providers from machines with no internet access, while keeping sensitive data and usage under administrator control.

## Goals

- **LLM proxy:** one DMZ endpoint for coding agents, with multiple providers (including self-hosted LLMs) and policy-based model switching.
- **Redaction:** sensitive internal information is redacted before a request leaves, and restored in the response.
- **Audit and monitoring:** every request is logged and viewable by administrators, with usage, cost and budget limits.
- **MCP gateway:** administrators curate an MCP catalog; users enable entries individually or through groups.
- **Skills:** approved skills, including those hosted on GitHub, served through a controlled registry.

Not goals: hosting LLMs, model tuning, or a general-employee chatbot UI.

## Status

Early development. Planning is complete for milestone M1 (an OpenAI-backed proxy with redaction and audit logging, verified with Codex CLI and GitHub Copilot CLI); no feature code exists yet. The vision, roadmap, architecture decisions and task list are in [`docs/greenfield/`](docs/greenfield/).

## Tech stack

Go (`cmd/`, `internal/`), PostgreSQL (pgx, sqlc, goose), and a React + Vite + TypeScript app in `web/`. The gateway is a stateless binary packaged for Docker Compose, with Kubernetes and Helm planned.

## Development

Requires Go, Node.js with npm, Docker and make.

- `make setup` installs dependencies and tools.
- `make check` runs format, lint and tests for Go and `web/`.
- `make run` starts the gateway and PostgreSQL with Docker Compose; `curl -f localhost:8080/healthz` returns 200 (set `GATEWAY_PORT` to change the host port).
- `make test-integration` runs build-tagged integration tests.

Agent rules are in `AGENTS.md` (`CLAUDE.md` imports it). `make setup` enables the git hooks in `.githooks/`. Work happens in git worktrees under `.worktrees/`, never directly on `main`.

## Similar projects

Related open-source projects, grouped by the part of the problem they address, for context and comparison. ai-platform is aimed at closed corporate networks, where a DMZ proxy is the only path out. Descriptions come from each project's GitHub description; check each project for its current scope and license.

### LLM gateways and proxies

| Project | What it is |
|---|---|
| [LiteLLM](https://github.com/BerriAI/litellm) | AI gateway that calls 100+ LLM APIs in the OpenAI format, with cost tracking, guardrails, load balancing and logging. |
| [OmniRoute](https://github.com/cheaper-inference/OmniRoute) | AI gateway with one OpenAI-compatible endpoint for many providers and models, smart routing, quota-aware fallback and caching. Works with Claude Code, Codex, Cursor, Cline and Copilot. |
| [Portkey AI Gateway](https://github.com/Portkey-AI/gateway) | AI gateway with integrated guardrails that routes to many LLMs through one API. |
| [Bifrost](https://github.com/maximhq/bifrost) | LLM, MCP and agent gateway with failover, load balancing, semantic caching, virtual keys and budgets. |
| [Kong](https://github.com/Kong/kong) | API and AI gateway. |
| [Apache APISIX](https://github.com/apache/apisix) | Cloud-native API gateway and AI gateway. |
| [Envoy AI Gateway](https://github.com/theagentrouter/agent-router) | Unified access to generative AI services, built on Envoy Gateway. |

### MCP gateways and registries

| Project | What it is |
|---|---|
| [IBM ContextForge](https://github.com/IBM/mcp-context-forge) | Gateway, registry and proxy in front of MCP, A2A and REST/gRPC APIs, with centralized discovery, guardrails and plugins. |
| [Docker MCP Gateway](https://github.com/docker/mcp-gateway) | `docker mcp` CLI plugin and MCP gateway. |
| [Microsoft MCP Gateway](https://github.com/microsoft/mcp-gateway) | Reverse proxy and management layer for MCP servers in Kubernetes, with session-aware routing and lifecycle management. |
| [agentgateway](https://github.com/agentgateway/agentgateway) | Agentic proxy for AI agents and MCP servers. |
| [Lasso MCP Gateway](https://github.com/lasso-security/mcp-gateway) | Plugin-based gateway that orchestrates other MCP servers. |
| [MetaMCP](https://github.com/metatool-ai/metamcp) | MCP aggregator, orchestrator, middleware and gateway in one Docker image (archived). |

### Governance, observability and cost

| Project | What it is |
|---|---|
| [Obot](https://github.com/obot-platform/obot) | AI governance platform. |
| [Langfuse](https://github.com/langfuse/langfuse) | AI engineering platform with an AI gateway, agent observability, evals, and prompt and skill management. |
| [Helicone](https://github.com/Helicone/helicone) | LLM observability platform for monitoring, evaluation and experimentation. |
| [TensorZero](https://github.com/tensorzero/tensorzero) | LLMOps platform combining an LLM gateway, observability, evaluation and optimization (archived). |

### Redaction and guardrails

| Project | What it is |
|---|---|
| [Presidio](https://github.com/data-privacy-stack/presidio) | Framework for detecting, redacting, masking and anonymizing sensitive data (PII) in text, images and structured data. |
| [NeMo Guardrails](https://github.com/NVIDIA-NeMo/Guardrails) | Library for programmable safety and security controls on LLM and agentic applications. |
| [LLM Guard](https://github.com/protectai/llm-guard) | Security toolkit for LLM interactions (archived). |

What ai-platform sets out to combine in one place: reversible redaction of outbound requests, fail-closed audit of every request, budgets and model switching, an administrator-controlled MCP catalog with per-user and group enablement, and a skill registry. See [`docs/greenfield/vision.md`](docs/greenfield/vision.md).

## License

Apache License 2.0; see [LICENSE](LICENSE).
