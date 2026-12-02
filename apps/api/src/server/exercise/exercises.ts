import { and, asc, eq, exerciseLog, getDb, gte, lt } from '@nori/db'
import type { Exercise, ExerciseInput, ExerciseUpdate, Range } from '@nori/shared'

type Row = typeof exerciseLog.$inferSelect

const toExercise = (row: Row): Exercise => ({
  id: row.id,
  activity: row.activity,
  durationMinutes: row.durationMinutes,
  caloriesBurnedKcal: row.caloriesBurnedKcal,
  performedAt: row.performedAt.toISOString(),
  muscleGroups: row.muscleGroups,
  note: row.note,
})

const owned = (userId: string, id: string) =>
  and(eq(exerciseLog.id, id), eq(exerciseLog.userId, userId))

export async function listExercises(userId: string, { from, to }: Range) {
  const rows = await getDb()
    .select()
    .from(exerciseLog)
    .where(
      and(
        eq(exerciseLog.userId, userId),
        gte(exerciseLog.performedAt, new Date(from)),
        lt(exerciseLog.performedAt, new Date(to)),
      ),
    )
    .orderBy(asc(exerciseLog.performedAt))
  return rows.map(toExercise)
}

export async function createExercise(userId: string, input: ExerciseInput) {
  const [row] = await getDb()
    .insert(exerciseLog)
    .values({ ...input, performedAt: new Date(input.performedAt), userId })
    .returning()
  if (!row) throw new Error('Insert returned no row')
  return toExercise(row)
}

/** Undefined when the record does not exist or belongs to someone else. */
export async function updateExercise(userId: string, id: string, changes: ExerciseUpdate) {
  const { performedAt, ...rest } = changes
  const [row] = await getDb()
    .update(exerciseLog)
    .set({ ...rest, ...(performedAt && { performedAt: new Date(performedAt) }) })
    .where(owned(userId, id))
    .returning()
  return row && toExercise(row)
}

export async function deleteExercise(userId: string, id: string) {
  const rows = await getDb().delete(exerciseLog).where(owned(userId, id)).returning()
  return rows.length > 0
}
