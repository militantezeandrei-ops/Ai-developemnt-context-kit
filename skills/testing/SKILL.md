---
name: testing
description: >-
  Run, write, and debug automated tests efficiently with fast targeted loops before
  full-suite verification. Use when adding test coverage, validating changes, or fixing test failures.
---

# Testing

Maximize confidence per token by running narrow test targets first and reading concise failure output.

## Workflow

1. **Use Verified Project Commands**
   - Check `AGENTS.md` for the exact single-test, full-suite, and lint/typecheck commands.
   - Match the repository's existing test runner, fixtures, and assertion style (inspect 1 nearby test file only).

2. **Write High-Signal Tests**
   - Cover happy path, boundary/edge cases, and error handling for changed behavior.
   - Prefer testing observable behavior and contracts over fragile private implementation details.
   - Keep fixtures small and deterministic; avoid network or wall-clock flakiness.

3. **Layered Execution (Token-Efficient)**
   - **Step A (Fast loop):** Run only the affected test file or single test case first.
   - **Step B (Analyze):** On failure, inspect only the failing assertion and stack trace; do not print verbose passing logs.
   - **Step C (Gate):** Once targeted tests pass, run lint/typecheck and the full relevant test suite before concluding.

4. **Concise Reporting**
   - Report exact commands executed and pass/fail counts; flag any skipped or unrun checks honestly.
