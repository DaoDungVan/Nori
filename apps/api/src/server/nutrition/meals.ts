import { and, asc, eq, getDb, gte, lt, mealLog, mealPhoto } from '@nori/db'
import type { Meal, MealInput, MealUpdate, Range } from '@nori/shared'

type Row = typeof mealLog.$inferSelect

const toMeal = (row: Row, hasPhoto: boolean): Meal => ({
  id: row.id,
  mealType: row.mealType,
  name: row.name,
  caloriesKcal: row.caloriesKcal,
  eatenAt: row.eatenAt.toISOString(),
  note: row.note,
  hasPhoto,
})

export const owned = (userId: string, id: string) =>
  and(eq(mealLog.id, id), eq(mealLog.userId, userId))

export async function listMeals(userId: string, { from, to }: Range) {
  const rows = await getDb()
    // The pictures themselves are asked for one at a time.
    .select({ meal: mealLog, photo: mealPhoto.mealId })
    .from(mealLog)
    .leftJoin(mealPhoto, eq(mealPhoto.mealId, mealLog.id))
    .where(
      and(
        eq(mealLog.userId, userId),
        gte(mealLog.eatenAt, new Date(from)),
        lt(mealLog.eatenAt, new Date(to)),
      ),
    )
    .orderBy(asc(mealLog.eatenAt))
  return rows.map(({ meal, photo }) => toMeal(meal, photo !== null))
}

export async function createMeal(userId: string, input: MealInput) {
  const [row] = await getDb()
    .insert(mealLog)
    .values({ ...input, eatenAt: new Date(input.eatenAt), userId })
    .returning()
  if (!row) throw new Error('Insert returned no row')
  return toMeal(row, false)
}

/** Undefined when the record does not exist or belongs to someone else. */
export async function updateMeal(userId: string, id: string, changes: MealUpdate) {
  const { eatenAt, ...rest } = changes
  const [row] = await getDb()
    .update(mealLog)
    .set({ ...rest, ...(eatenAt && { eatenAt: new Date(eatenAt) }) })
    .where(owned(userId, id))
    .returning()
  if (!row) return undefined
  const photos = await getDb()
    .select({ id: mealPhoto.mealId })
    .from(mealPhoto)
    .where(eq(mealPhoto.mealId, id))
  return toMeal(row, photos.length > 0)
}

export async function deleteMeal(userId: string, id: string) {
  const rows = await getDb().delete(mealLog).where(owned(userId, id)).returning()
  return rows.length > 0
}
