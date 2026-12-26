---
name: bootstrap-context
description: >-
  Scan a new or existing repository once with minimal token usage and populate
  AGENTS.md and docs/ai/* strictly within their line budgets. Use when setting up
  AI context for a project or refreshing stale project maps after major refactors.
---

# Bootstrap Context

Populate `AGENTS.md` and `docs/ai/*` concisely so future sessions never waste tokens rediscovering the repository.

## Workflow

1. **Shallow Discovery Only**
   - Read `.aiignore` first and never inspect ignored directories or lockfiles.
   - Run one shallow top-level directory listing (max depth 2) and read only key manifest files (`package.json`, `pyproject.toml`, `Cargo.toml`, `go.mod`, `Makefile`, `docker-compose.yml`, etc.) in parallel.
   - Read `README.md` only if it is short; otherwise skim headings and setup commands.

2. **Fill Tier 0 (`AGENTS.md`, max 80 lines)**
   - Fill Project Identity (Name, 1-line Purpose, Stack).
   - Fill exact verified commands (`Install`, `Dev`, `Build`, `Test (single)`, `Test (all)`, `Lint / Typecheck`).
   - Add 1-3 real project guardrails discovered from config/CI.

3. **Fill Tier 2 (`docs/ai/CODEBASE_MAP.md`, max 60 lines)**
   - Record tech stack, 1-line-per-folder directory table, key entry points, path aliases, and env file locations.
   - Keep entries factual; link to files instead of copying code.

4. **Fill Tier 3 Only Where Evidence Exists**
   - `docs/ai/ARCHITECTURE.md` (max 100 lines): module boundaries, primary data flow, external integrations.
   - `docs/ai/DATABASE.md` (if present, max 80 lines): link to schema/migrations paths and list core entities; never paste raw SQL DDL.
   - `docs/ai/DESIGN.md` (if present, max 80 lines): link to theme/token files, UI library, typography, and motion config; leave clean `TODO`s for unchosen brand tokens.
   - `docs/ai/REQUIREMENTS.md` & `docs/ai/DECISIONS.md`: populate only confirmed facts; leave clean `TODO` markers for business requirements not inferable from code.

5. **Initialize Tier 1 (`docs/ai/HANDOFF.md` & `docs/ai/TASKS.md`)**
   - Set `HANDOFF.md` status to `Ready` with a short initial state.
   - Seed `TASKS.md` with any immediate setup tasks if present.

## Verification
- Confirm every edited file obeys its `<!-- Budget: max N lines -->` header.
- Report a compact list of populated files and any remaining `TODO` items requiring user input.
