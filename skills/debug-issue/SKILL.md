---
name: debug-issue
description: >-
  Diagnose and fix bugs systematically without reading unrelated code. Use when
  investigating errors, failing tests, regressions, unexpected runtime behavior, or build failures.
---

# Debug Issue

Isolate the root cause quickly using evidence-driven, narrow reads instead of broad file dumps.

## Workflow

1. **Capture the Signal**
   - Collect the exact error message, stack trace, failing command, or reproduction steps first.
   - Do not guess or edit code before reproducing or verifying the failure path.

2. **Narrow the Blast Radius**
   - Use the stack trace + `docs/ai/CODEBASE_MAP.md` to pinpoint the exact module and line numbers.
   - Read only the implicated line ranges and immediate callers/callees in parallel.

3. **Hypothesize Before Editing**
   - State the root cause clearly in 1-2 sentences and confirm how it explains the observed symptoms.
   - If multiple causes are plausible, run the cheapest single check (log, targeted test, or typecheck) to eliminate candidates.

4. **Minimal Fix + Regression Test**
   - Fix the root cause directly; avoid masking errors with silent catches or broad workarounds.
   - Add or update a targeted regression test that fails before the fix and passes after.

5. **Verify**
   - Re-run the failing reproduction/test first, then run related test suites and typecheck/lint.
   - If the bug revealed a non-obvious constraint or pitfall, record a 1-line note in `docs/ai/DECISIONS.md` or `AGENTS.md` guardrails.
