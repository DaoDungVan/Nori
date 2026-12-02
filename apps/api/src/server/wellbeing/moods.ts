import { and, asc, eq, getDb, gte, lt, moodLog } from '@nori/db'
import type { Mood, MoodInput, MoodUpdate, Range } from '@nori/shared'

type Row = typeof moodLog.$inferSelect

const toMood = (row: Row): Mood => ({
  id: row.id,
  mood: row.mood,
  loggedAt: row.loggedAt.toISOString(),
  note: row.note,
})

const owned = (userId: string, id: string) => and(eq(moodLog.id, id), eq(moodLog.userId, userId))

export async function listMoods(userId: string, { from, to }: Range) {
  const rows = await getDb()
    .select()
    .from(moodLog)
    .where(
      and(
        eq(moodLog.userId, userId),
        gte(moodLog.loggedAt, new Date(from)),
        lt(moodLog.loggedAt, new Date(to)),
      ),
    )
    .orderBy(asc(moodLog.loggedAt))
  return rows.map(toMood)
}

export async function createMood(userId: string, input: MoodInput) {
  const [row] = await getDb()
    .insert(moodLog)
    .values({ ...input, loggedAt: new Date(input.loggedAt), userId })
    .returning()
  if (!row) throw new Error('Insert returned no row')
  return toMood(row)
}

/** Undefined when the record does not exist or belongs to someone else. */
export async function updateMood(userId: string, id: string, changes: MoodUpdate) {
  const { loggedAt, ...rest } = changes
  const [row] = await getDb()
    .update(moodLog)
    .set({ ...rest, ...(loggedAt && { loggedAt: new Date(loggedAt) }) })
    .where(owned(userId, id))
    .returning()
  return row && toMood(row)
}

export async function deleteMood(userId: string, id: string) {
  const rows = await getDb().delete(moodLog).where(owned(userId, id)).returning()
  return rows.length > 0
}
