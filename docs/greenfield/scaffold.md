---
version: 1
status: approved
inputs: [architecture]
---

# Scaffold — ai-platform

Go core with a `web/` app in one repository (module `github.com/jinrudals/ai-platform`). Runtime, storage and packaging follow ADR-002, ADR-005 and ADR-006.

## Layout

```
cmd/gateway/       gateway binary (proxy, auth, redaction, audit, minimal log viewer in M1)
cmd/adminctl/      admin CLI (accounts, teams, tokens)
internal/auth/    identity port and token auth (ADR-004)
internal/redact/  redaction pipeline and stages (ADR-003)
internal/audit/   audit port and PostgreSQL implementation (ADR-005)
internal/provider/ provider adapter interface and OpenAI adapter (ADR-007)
internal/proxy/   request flow and streaming
internal/store/   sqlc-generated query code
db/migrations/    goose SQL migrations
db/queries/       sqlc SQL queries
web/              React + Vite + TypeScript app (admin UI from M2)
deploy/compose/   Docker Compose stack (gateway + PostgreSQL)
deploy/helm/      Helm chart (planned in a later milestone)
test/             integration and end-to-end tests (build-tagged)
scripts/          helper scripts
docs/             greenfield documents and ADRs
Makefile          setup, check, run and related targets
```

## Toolchain

| Concern | Choice | Reason / ADR |
|---|---|---|
| Runtime | Go (1.27 locally; pinned in `go.mod`) | ADR-002 |
| HTTP | stdlib `net/http` with Go 1.22+ routing | The gateway is mostly a streaming proxy; no framework needed |
| Dependency manager | Go modules; npm for `web/` | Defaults for each ecosystem |
| Database access | pgx + sqlc | Explicit SQL for an append-heavy audit store; chosen over hand-written SQL and GORM |
| Migrations | goose (SQL files in `db/migrations/`) | Chosen with sqlc; ADR-005 |
| Formatter / linter | gofmt + goimports, golangci-lint; ESLint + Prettier for `web/` | Standard for each ecosystem |
| Test runner | `go test` (testcontainers-go for PostgreSQL integration tests); Vitest for `web/` | Integration tests build-tagged so `check` stays Docker-free |
| Web stack | React + Vite + TypeScript | Chosen now for M2 admin UI; npm as package manager |
| Task runner | make | Already available; one entry point for all three commands |

## Commands

| Command | Runs | Expected result |
|---|---|---|
| `make setup` | `go mod download`; `npm ci` in `web/`; install pinned tools (sqlc, goose, golangci-lint) | Exits 0 and `go build ./...` works |
| `make check` | gofmt/goimports check; `golangci-lint run`; `go test ./...`; `npm run lint` and `npm test` in `web/` | format, lint and tests pass |
| `make run` | `docker compose up` for gateway and PostgreSQL | `curl -f localhost:8080/healthz` returns 200 |

`make test-integration` runs the build-tagged PostgreSQL and end-to-end tests and is not part of `check`.

## Conventions
- Branches: `<type>/<short-name>` (for example `feat/audit-port`), always created in a git worktree under `.worktrees/`; never commit on `main`.
- Commits: Conventional Commits, with the `Co-authored-by: Copilot` trailer.
- Merges: fast-forward into `main`.

## Changelog
- v1: initial scaffold.
