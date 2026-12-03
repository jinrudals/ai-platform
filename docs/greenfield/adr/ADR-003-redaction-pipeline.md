---
version: 1
status: accepted
---

# ADR-003 — Redaction: pluggable pipeline, reversible, rules in M1

## Context
Sensitive data must be removed from outbound requests with high recall and low added latency, and coding tasks need the model's answer to still refer to the real values. Drivers: V-2, V-10, V-11, R-M1-3.

## Options
1. Rules only — deterministic, fast, auditable and admin-editable; misses free-form or context-dependent sensitive text.
2. Rules plus an ML/NER detector — higher recall on free text; adds latency, a heavier deployment and false positives on code.
3. Pluggable pipeline, rules in M1 — meets M1 quickly and protects the latency budget; small up-front cost to design the stage interface.

## Decision
Option 3. Detectors are stages behind one interface; M1 ships rule-based stages only (regex, checksums, dictionaries, entropy). Redaction is reversible: sensitive values are replaced by placeholders (for example `<SECRET_1>`) and restored in the response, including across streamed chunk boundaries. The placeholder mapping is derived deterministically per request from the request content, lives only in memory for the request, and is never sent upstream; since clients resend history each turn, no cross-request state is needed. Revisit when measured recall on free text is below target.
