import { sql } from 'drizzle-orm'
import { drizzle } from 'drizzle-orm/postgres-js'
import postgres from 'postgres'

function createDb(url: string) {
  return drizzle(postgres(url, { max: 5, connect_timeout: 5 }))
}

let instance: ReturnType<typeof createDb> | undefined

/** Created on first use so that builds do not need a database. */
export function getDb() {
  if (!instance) {
    const url = process.env.DATABASE_URL
    if (!url) throw new Error('DATABASE_URL is not set')
    instance = createDb(url)
  }
  return instance
}

export async function pingDb() {
  await getDb().execute(sql`select 1`)
}
