# ai-platform

DMZ LLM proxy, MCP gateway and admin tooling for using AI on closed corporate networks. Plans and decisions live in `docs/greenfield/`.

## Commands

- `make setup` installs dependencies and pinned tools.
- `make check` runs format, lint and tests for Go and `web/`.
- `make run` starts the gateway and PostgreSQL with Docker Compose; `curl -f localhost:8080/healthz` returns 200 (set `GATEWAY_PORT` to change the host port).
- `make test-integration` runs build-tagged integration tests.

Agent rules are in `AGENTS.md` (`CLAUDE.md` imports it). `make setup` enables the git hooks in `.githooks/`.
