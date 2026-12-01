import { defineConfig } from 'drizzle-kit'

export default defineConfig({
  dialect: 'postgresql',
  schema: './src/schema.ts',
  out: './drizzle',
  dbCredentials: {
    // Fallback is the local compose database only.
    url: process.env.DATABASE_URL ?? 'postgresql://nori:nori@localhost:5434/nori',
  },
})
