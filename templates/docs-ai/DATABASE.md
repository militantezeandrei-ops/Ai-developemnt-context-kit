<!-- Tier 3 (Cold) | Budget: max 80 lines | Pointer-first: link to schema/migrations; do not paste DDL. -->
# Database Context

## Source of Truth
- **Engine:** <!-- e.g., PostgreSQL 16 / SQLite / MongoDB -->
- **ORM / Query Layer:** <!-- e.g., Prisma / Drizzle / SQLAlchemy / Raw SQL -->
- **Schema File:** `<!-- e.g., prisma/schema.prisma or db/schema.ts -->`
- **Migrations Dir:** `<!-- e.g., supabase/migrations/ or alembic/versions/ -->`
- **Migrate Command:** `<!-- TODO -->`
- **Seed / Reset Command:** `<!-- TODO -->`

## Core Entities
| Entity / Table | Purpose | Key Relations | Invariants |
| :--- | :--- | :--- | :--- |
| <!-- `users` --> | <!-- Accounts --> | <!-- `1:N projects` --> | <!-- Unique `email` --> |

## Access, Indexes & Tenancy Rules
- **Tenancy / Isolation:** <!-- e.g., RLS on `org_id` or query-level scoping -->
- **Critical Indexes:** <!-- High-traffic lookups to preserve -->

## Migration Guardrails
- Always create a new forward migration; never edit applied migrations.
- Prefer additive changes (expand -> backfill -> contract) for zero-downtime releases.
