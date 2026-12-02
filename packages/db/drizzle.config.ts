import { existsSync } from 'node:fs'
import { defineConfig } from 'drizzle-kit'

// Scripts run inside packages/db; the one .env file is at the repository root.
if (existsSync('../../.env')) process.loadEnvFile('../../.env')

export default defineConfig({
  dialect: 'postgresql',
  schema: './src/schema.ts',
  out: './drizzle',
  dbCredentials: {
    // No fallback: a missing DATABASE_URL must not migrate some other database.
    url: process.env.DATABASE_URL ?? '',
  },
})
