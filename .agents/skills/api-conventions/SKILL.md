---
name: api-conventions
description: Nori conventions for apps/api (Next.js route handlers) — boundaries, validation, error shape, ownership checks and gates. Load before any backend work.
---

# API conventions

These complement `AGENTS.md` and `apps/api/AGENTS.md`.

- Route handlers live in `src/app/api/**/route.ts`. Check the Next.js version in `package.json` and its docs before using a framework feature from memory.
- `apps/api` imports only `@nori/shared` and `@nori/db`, by package name.
- Validate every input with a shared zod schema before business logic. Database constraints are the second line.
- Define one error envelope (`code`, `message`) in `packages/shared` with the first route that needs it, and reuse it everywhere. Never return driver messages or stack traces.
- Authenticate, then scope queries by owner. Add a test where user B requests user A's record.
- Data access goes through Drizzle from `@nori/db`; infer row types from tables.
- Logs: no secrets, no request bodies, no user-entered health data.
- Secrets come from environment variables; document new ones in `.env.example`.
- Finish with `bun run verify`; report only commands you ran.
