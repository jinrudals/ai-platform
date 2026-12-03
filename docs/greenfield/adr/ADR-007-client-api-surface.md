---
version: 1
status: accepted
---

# ADR-007 — Client API surface: OpenAI Responses and Chat Completions pass-through

## Context
Codex CLI uses the OpenAI Responses API and many tools use Chat Completions; M1 verifies both Codex CLI and GitHub Copilot CLI against OpenAI. Drivers: V-1, V-3, R-M1-1, R-M1-2.

## Options
1. Responses and Chat Completions pass-through with redaction — matches both M1 tools; couples handlers to OpenAI shapes.
2. Chat Completions only — smaller; risks Codex CLI incompatibility.
3. Normalized internal format from the start — ready for multi-provider; more work before M1 value.

## Decision
Option 1 in M1. Provider access is kept behind a provider adapter interface so that a provider-neutral request model can be introduced in M4 when Anthropic and routing arrive; that refactor is a known cost. Whether Copilot CLI can be pointed at a custom OpenAI-compatible endpoint is unverified and must be tested first in M1. Revisit when the second provider (M4) is started.
