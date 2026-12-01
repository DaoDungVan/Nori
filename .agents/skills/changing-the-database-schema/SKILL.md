---
name: changing-the-database-schema
description: Use when adding, altering or dropping a table, column, index or constraint in packages/db, or generating and applying Drizzle migrations in Nori.
---

# Changing the database schema

PostgreSQL with Drizzle ORM. Never propose Prisma.

```bash
# 1. edit packages/db/src/schema.ts
bun run db:generate
# 2. read the generated SQL in packages/db/drizzle/
docker compose up -d postgres
bun run db:migrate
```

- A rename can generate `DROP` + `ADD` and lose data. Check the SQL.
- Never edit a migration that has been merged or applied elsewhere; add a new one.
- Never use `drizzle-kit push`.
- UUID primary keys; timestamps `withTimezone`; user data has an owner column with a foreign key and index.
- Units in column names or documented (`duration_minutes`).
- Infer types from tables; HTTP shapes go to `packages/shared`.
- Update `packages/db/AGENTS.md` if an invariant changes.
