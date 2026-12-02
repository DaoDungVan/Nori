import { sql } from 'drizzle-orm'
import type { PgDatabase, PgQueryResultHKT } from 'drizzle-orm/pg-core'
import { drizzle } from 'drizzle-orm/postgres-js'
import postgres from 'postgres'
import * as schema from './schema'

export { and, asc, eq, gte, lt } from 'drizzle-orm'
export * from './schema'
export { schema }

export type Db = PgDatabase<PgQueryResultHKT, typeof schema>

function createDb(url: string): Db {
  // prepare: false keeps pooled connections (Neon, PgBouncer) working.
  return drizzle(postgres(url, { max: 5, connect_timeout: 10, prepare: false }), { schema })
}

let instance: Db | undefined

/** Created on first use so that builds do not need a database. */
export function getDb(): Db {
  if (!instance) {
    const url = process.env.DATABASE_URL
    if (!url) throw new Error('DATABASE_URL is not set')
    instance = createDb(url)
  }
  return instance
}

/** For tests only: see `@nori/db/testing`. */
export function setDb(db: Db | undefined) {
  instance = db
}

export async function pingDb() {
  await getDb().execute(sql`select 1`)
}
