<!-- Budget: max 80 lines. Always loaded at session start. Keep ultra-lean. -->
# AGENTS.md

## Project Identity
- **Name:** <!-- TODO: Project name -->
- **Purpose:** <!-- TODO: 1-line summary of what this system does -->
- **Stack:** <!-- TODO: Runtime / Framework / DB / Test runner -->

## Commands
- **Install:** `<!-- TODO -->`
- **Dev:** `<!-- TODO -->`
- **Build:** `<!-- TODO -->`
- **Test (single):** `<!-- TODO: fastest targeted test command -->`
- **Test (all):** `<!-- TODO -->`
- **Lint / Typecheck:** `<!-- TODO -->`

## Context Loading Protocol (Strict 3-Tier Budget)
Minimize token usage by loading only the tier required for the current task:
1. **Tier 0 (Always loaded):** This `AGENTS.md` only.
2. **Tier 1 (Session start — read first):** `docs/ai/HANDOFF.md` and `docs/ai/TASKS.md`. Stop there unless code work requires more context.
3. **Tier 2 (Repo orientation):** Read `docs/ai/CODEBASE_MAP.md` *before* running broad directory listings or searches.
4. **Tier 3 (On-demand — read ONLY when the task touches that area):**

| When task touches... | Read |
| :--- | :--- |
| Feature scope or acceptance criteria | `docs/ai/REQUIREMENTS.md` |
| System boundaries, modules, or data flow | `docs/ai/ARCHITECTURE.md` |
| Schema, migrations, queries, or models | `docs/ai/DATABASE.md` *(if present)* |
| UI, layout, design tokens, or motion | `docs/ai/DESIGN.md` *(if present)* |
| Past architectural choices or trade-offs | `docs/ai/DECISIONS.md` |

## Token-Efficiency Rules
- **Targeted reads:** Read specific line ranges around symbols; do not dump entire large files.
- **Batch tool calls:** Issue independent file reads and searches in parallel.
- **Respect `.aiignore`:** Never read lockfiles, `node_modules/`, build outputs, vendor code, or large generated fixtures.
- **Fast feedback:** Run targeted unit/integration tests first; run the full suite only before finishing.
- **Minimal diffs & output:** Keep edits scoped to the task; summarize changes instead of pasting unchanged code.
- **Pointers over duplication:** Never copy full SQL DDL, long configs, or code blocks into `docs/ai/*`; link to source files and obey each doc's line budget.

## Skills (Progressive Disclosure)
Task workflows live in `.agents/skills/*/SKILL.md` and are discovered on demand. Prefer activating the matching skill for project bootstrap, feature work, debugging, UI work, DB changes, testing, and session handoff.

## Guardrails
- Never commit secrets, `.env` files, or credentials.
- Never modify already-applied database migrations; always add a new migration.
- <!-- TODO: Add 1-3 project-specific non-negotiable rules -->
