// A real PostgreSQL engine running in-process, so that tests run the real
// migrations and queries without a server. Never imported by application code.
import { resolve } from 'node:path'
import { PGlite } from '@electric-sql/pglite'
import { drizzle } from 'drizzle-orm/pglite'
import { migrate } from 'drizzle-orm/pglite/migrator'
import { type Db, schema, setDb } from './index'

export async function useTestDb() {
  const client = new PGlite()
  const db = drizzle(client, { schema })
  await migrate(db, { migrationsFolder: resolve(import.meta.dirname, '../drizzle') })
  setDb(db as unknown as Db)

  return async () => {
    setDb(undefined)
    await client.close()
  }
}
