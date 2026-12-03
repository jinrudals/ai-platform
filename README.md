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

Related open-source projects, for context and comparison. ai-platform is aimed at closed corporate networks, where a DMZ proxy is the only path out.

| Project | What it is |
|---|---|
| [LiteLLM](https://github.com/BerriAI/litellm) | AI gateway that calls 100+ LLM APIs in the OpenAI format, with cost tracking, guardrails, load balancing and logging. |
| [Obot](https://github.com/obot-platform/obot) | AI governance platform. |
| [Portkey AI Gateway](https://github.com/Portkey-AI/gateway) | AI gateway with integrated guardrails that routes to many LLMs through one API. |
| [Bifrost](https://github.com/maximhq/bifrost) | LLM, MCP and agent gateway with failover, virtual keys and budgets. |
| [IBM ContextForge](https://github.com/IBM/mcp-context-forge) | Gateway, registry and proxy in front of MCP, A2A and REST/gRPC APIs. |

What ai-platform sets out to combine in one place: reversible redaction of outbound requests, fail-closed audit of every request, budgets and model switching, an administrator-controlled MCP catalog with per-user and group enablement, and a skill registry. See [`docs/greenfield/vision.md`](docs/greenfield/vision.md).

## License

Apache License 2.0; see [LICENSE](LICENSE).
