# AGENTS.md

Rules for AI coding agents (Copilot CLI, Codex CLI, Claude Code) working in this repo. Plans and decisions live in `docs/greenfield/`; read `vision.md`, `roadmap.md`, `architecture.md`, the ADRs in `docs/greenfield/adr/` and the current `docs/greenfield/todo/M<n>.md` before changing code.

## Commands

The commands are defined in `docs/greenfield/scaffold.md`; use exactly these.

- `make setup` installs dependencies and tools and enables the git hooks.
- `make check` runs format, lint and tests for Go and `web/`.
- `make run` starts the gateway and PostgreSQL with Docker Compose.

## Rules

Each rule is enforced by the command shown, or is advisory.

1. Run `make check` before every commit and report its result. (Enforced: `.githooks/pre-commit` and CI.)
2. Never commit on `main`. Work in a git worktree under `.worktrees/` (`git worktree add .worktrees/<dir> -b <type>/<short-name>`). (Enforced: `.githooks/pre-commit`.)
3. Branch names are `<type>/<short-name>`. Commits use Conventional Commits and end with the trailer `Co-authored-by: Copilot <223556219+Copilot@users.noreply.github.com>` when an agent authored them. (Format enforced: `.githooks/commit-msg`; trailer advisory.)
4. Do not edit generated code in `internal/store/` and do not edit applied goose migrations in `db/migrations/`; add a new migration and run `sqlc generate`. (Generated code enforced: CI diff check; migrations advisory.)
5. Respect the ADR boundaries: audit, identity and provider access go through their ports in `internal/audit`, `internal/auth` and `internal/provider`; handlers must not import a concrete provider. (Advisory.)
6. Never put real keys, tokens, credentials or customer data in files, tests or fixtures. (Enforced: gitleaks in `.githooks/pre-commit` and CI.)
7. Never edit an accepted ADR; supersede it with a new ADR and mark the old one `superseded`. (Advisory; `check_artifacts.py` validates the documents.)
8. Keep `docs/greenfield/` valid: `python3 scripts/check_artifacts.py docs/greenfield` must report 0 problems. (Enforced: CI.)
9. Do not add feature code outside the approved tasks in `docs/greenfield/todo/M<n>.md`; update the task status (`pending`, `in_progress`, `done`) as you work. (Advisory.)

## Architecture boundaries

- Go core in `cmd/` and `internal/`; the gateway is stateless and PostgreSQL is the only required stateful dependency (ADR-006).
- Redaction is a pluggable pipeline in `internal/redact` and is reversible (ADR-003).
- Every request is audit-written before it is forwarded; if the audit write fails, the request is rejected (ADR-005).
- Callers are identified by issued tokens behind the identity port (ADR-004).
- The M1 API surface is OpenAI Responses and Chat Completions pass-through behind the provider adapter (ADR-007).
- `web/` is the React + Vite + TypeScript app.
