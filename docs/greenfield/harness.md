---
version: 1
status: approved
inputs: [architecture, scaffold]
---

# Harness — ai-platform

`AGENTS.md` is the single source of agent rules. Commands come from `scaffold.md` and are not redefined.

## Agent products
- GitHub Copilot CLI → `AGENTS.md`
- Codex CLI → `AGENTS.md`
- Claude Code → `CLAUDE.md`, a one-line file that imports `AGENTS.md`

## AGENTS.md rules

| Rule | Enforced by |
|---|---|
| Use the scaffold commands `make setup`, `make check`, `make run` | Same commands as `scaffold.md`; not redefined |
| Run `make check` before every commit and report its result | `.githooks/pre-commit` runs `make check`; CI runs it again |
| Never commit on `main`; work in a git worktree under `.worktrees/` | `.githooks/pre-commit` rejects commits on `main`; branch protection once a remote exists (manual) |
| Branch names are `<type>/<short-name>`; commits use Conventional Commits with the `Co-authored-by: Copilot` trailer | `.githooks/commit-msg` checks the format |
| Do not edit generated code (`internal/store/`) or applied goose migrations; add a new migration | CI runs `sqlc generate` and fails on a diff; advisory for applied migrations |
| Follow the ADR boundaries: audit, identity and provider access go through their ports; no handler imports a concrete provider | advisory |
| Never put real keys, tokens or customer data in files, tests or fixtures | gitleaks in `.githooks/pre-commit` and in CI |
| Never change an accepted ADR; supersede it with a new one | advisory; `check_artifacts.py` validates the documents |
| Keep `docs/greenfield/` valid | CI runs `check_artifacts.py` |
| Do not add feature code outside the approved `todo/M<n>.md` tasks | advisory |

## Verification
- CI: GitHub Actions on pull requests and pushes to `main` runs `make check`, a `sqlc generate` diff check, `check_artifacts.py` and gitleaks.
- Secret scanning: gitleaks, in the pre-commit hook and in CI.
- Hooks: plain scripts in `.githooks/`, activated by `make setup` through `core.hooksPath`. `pre-commit` blocks commits on `main`, runs gitleaks on staged changes and runs `make check`; `commit-msg` checks the Conventional Commits format. A required status check on `main` needs the GitHub remote and is a manual follow-up.

## Project skills (to write later)
- Add an ADR
- Start a task from `todo/M<n>.md`
- Add a DB migration and queries
- Add a redaction stage
- Add a provider adapter

## Changelog
- v1: initial harness.
