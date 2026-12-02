import { and, asc, eq, getDb, gte, lt, sleepLog } from '@nori/db'
import type { Range, Sleep, SleepInput } from '@nori/shared'

type Row = typeof sleepLog.$inferSelect

const toSleep = (row: Row): Sleep => ({
  id: row.id,
  bedAt: row.bedAt.toISOString(),
  wokeAt: row.wokeAt.toISOString(),
  quality: row.quality,
})

const toRow = (input: SleepInput) => ({
  bedAt: new Date(input.bedAt),
  wokeAt: new Date(input.wokeAt),
  quality: input.quality,
})

const owned = (userId: string, id: string) => and(eq(sleepLog.id, id), eq(sleepLog.userId, userId))

/** Nights are listed by when the user woke up. */
export async function listSleeps(userId: string, { from, to }: Range) {
  const rows = await getDb()
    .select()
    .from(sleepLog)
    .where(
      and(
        eq(sleepLog.userId, userId),
        gte(sleepLog.wokeAt, new Date(from)),
        lt(sleepLog.wokeAt, new Date(to)),
      ),
    )
    .orderBy(asc(sleepLog.wokeAt))
  return rows.map(toSleep)
}

export async function createSleep(userId: string, input: SleepInput) {
  const [row] = await getDb()
    .insert(sleepLog)
    .values({ ...toRow(input), userId })
    .returning()
  if (!row) throw new Error('Insert returned no row')
  return toSleep(row)
}

/** Undefined when the record does not exist or belongs to someone else. */
export async function updateSleep(userId: string, id: string, input: SleepInput) {
  const [row] = await getDb()
    .update(sleepLog)
    .set(toRow(input))
    .where(owned(userId, id))
    .returning()
  return row && toSleep(row)
}

export async function deleteSleep(userId: string, id: string) {
  const rows = await getDb().delete(sleepLog).where(owned(userId, id)).returning()
  return rows.length > 0
}
