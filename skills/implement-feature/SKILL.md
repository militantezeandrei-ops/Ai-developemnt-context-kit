---
name: implement-feature
description: >-
  Plan, implement, and verify a feature with minimal token usage and tight diff scope.
  Use when adding new functionality, endpoints, components, or behavior to the system.
---

# Implement Feature

Deliver a working, verified feature while keeping context reads targeted and diffs small.

## Workflow

1. **Targeted Context Load**
   - Read `docs/ai/TASKS.md` and `docs/ai/CODEBASE_MAP.md` (if not already in context).
   - Open Tier 3 docs (`REQUIREMENTS.md`, `ARCHITECTURE.md`, `DATABASE.md`) **only** for layers this feature touches.

2. **Minimal Exploration**
   - Locate target files using `CODEBASE_MAP.md` or focused symbol search before reading files.
   - Read only the relevant line ranges and 1 nearby reference file to match local conventions. Batch independent reads in parallel.

3. **Compact Plan**
   - Before editing, confirm: exact files to touch, interfaces/contracts affected, edge cases, and the fastest test command to verify.
   - If requirements are ambiguous or require an architectural trade-off, ask the user before writing code.

4. **Scoped Implementation**
   - Apply minimal, idiomatic edits matching existing project patterns.
   - Avoid unrelated refactors, formatting churn, or speculative abstractions.

5. **Verify & Update State**
   - Run the narrowest relevant test(s) first, then lint/typecheck, then broader tests if shared code changed.
   - Update `docs/ai/TASKS.md` status. If an architectural choice was made, add 1 row to `docs/ai/DECISIONS.md`.
   - Report changed files (as links) and verification results concisely.
