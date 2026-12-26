---
name: database-change
description: >-
  Safely design, migrate, and verify database schema, index, policy, or query changes.
  Use when modifying tables, columns, migrations, ORM models, RLS policies, seeds, or queries.
---

# Database Change

Evolve data models safely with forward-only migrations and pointer-first documentation.

## Workflow

1. **Read Source of Truth First**
   - Read `docs/ai/DATABASE.md` and then only the relevant section of the actual schema file and latest migration(s).
   - Never rely on memory or assume column types, constraints, or indexes without inspecting the schema file.

2. **Safety & Compatibility Check**
   - Verify nullability, defaults, foreign keys, cascades, unique constraints, and indexes for new query patterns.
   - Check tenancy/authorization rules (e.g., RLS policies, org/user scoping) on every new or modified table.
   - For breaking renames/drops in live systems, prefer expand -> backfill -> contract across separate migrations.
   - **Never** edit an already-applied migration; always generate a new forward migration.

3. **Implement & Update Code Layer**
   - Create the migration and update ORM models/types, query layer, and validation schemas in sync.
   - Avoid N+1 queries and select only required columns on hot paths.

4. **Verify & Update Pointers**
   - Run the project's migrate/reset/seed commands and targeted DB/integration tests.
   - Update `docs/ai/DATABASE.md` entities/invariants table concisely (within its 80-line budget)—link to files, never paste full SQL DDL.
