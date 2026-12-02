import { and, asc, eq, getDb, gte, lt, mealLog } from '@nori/db'
import type { Meal, MealInput, MealUpdate, Range } from '@nori/shared'

type Row = typeof mealLog.$inferSelect

const toMeal = (row: Row): Meal => ({
  id: row.id,
  mealType: row.mealType,
  name: row.name,
  caloriesKcal: row.caloriesKcal,
  eatenAt: row.eatenAt.toISOString(),
  note: row.note,
})

const owned = (userId: string, id: string) => and(eq(mealLog.id, id), eq(mealLog.userId, userId))

export async function listMeals(userId: string, { from, to }: Range) {
  const rows = await getDb()
    .select()
    .from(mealLog)
    .where(
      and(
        eq(mealLog.userId, userId),
        gte(mealLog.eatenAt, new Date(from)),
        lt(mealLog.eatenAt, new Date(to)),
      ),
    )
    .orderBy(asc(mealLog.eatenAt))
  return rows.map(toMeal)
}

export async function createMeal(userId: string, input: MealInput) {
  const [row] = await getDb()
    .insert(mealLog)
    .values({ ...input, eatenAt: new Date(input.eatenAt), userId })
    .returning()
  if (!row) throw new Error('Insert returned no row')
  return toMeal(row)
}

/** Undefined when the record does not exist or belongs to someone else. */
export async function updateMeal(userId: string, id: string, changes: MealUpdate) {
  const { eatenAt, ...rest } = changes
  const [row] = await getDb()
    .update(mealLog)
    .set({ ...rest, ...(eatenAt && { eatenAt: new Date(eatenAt) }) })
    .where(owned(userId, id))
    .returning()
  return row && toMeal(row)
}

export async function deleteMeal(userId: string, id: string) {
  const rows = await getDb().delete(mealLog).where(owned(userId, id)).returning()
  return rows.length > 0
}
