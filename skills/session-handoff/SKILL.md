---
name: session-handoff
description: >-
  Wrap up a development session by updating HANDOFF.md, pruning TASKS.md, recording
  decisions, and enforcing token-budget line limits across docs/ai/*. Use at the end of a
  work session or before switching tasks/branches.
---

# Session Handoff

Leave the repository in a clean, compact state so the next session resumes in seconds on Tier 1 context alone.

## Workflow

1. **Check Current Repo State**
   - Run `git status` (short) and `git diff --stat` to capture exact modified files and branch/commit state.

2. **Overwrite `docs/ai/HANDOFF.md` (Strict Max: 50 lines)**
   - **Overwrite** the file completely—never append chronological logs.
   - Include: date, branch/commit, status, 3-5 bullets of completed work with file paths, exact stopping point, next 1-3 concrete actions, and any blockers or open decisions.

3. **Prune `docs/ai/TASKS.md` (Strict Max: 70 lines)**
   - Update active/completed checkboxes and re-order `Up Next`.
   - Prune older completed items (keep at most 5 recent items; git history holds the rest).

4. **Sync Tier 2/3 Only If Changed**
   - Update `docs/ai/CODEBASE_MAP.md` only if directories, entry points, or stack changed.
   - Append 1 table row to `docs/ai/DECISIONS.md` only if a meaningful technical/architectural decision was made.
   - Update `docs/ai/DATABASE.md` or `docs/ai/ARCHITECTURE.md` only if contracts/entities changed.

5. **Enforce Line Budgets**
   - Verify line counts stay within each file's budget (`AGENTS.md` <=80, `HANDOFF.md` <=50, `TASKS.md` <=70, `CODEBASE_MAP.md` <=60, `DATABASE.md`/`DESIGN.md`/`DECISIONS.md` <=80, `ARCHITECTURE.md`/`REQUIREMENTS.md` <=100). Trim prose before finishing.
   - Output a <=5-line summary of the handoff state.
