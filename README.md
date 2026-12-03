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

## License

Apache License 2.0; see [LICENSE](LICENSE).
