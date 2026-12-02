import { eq, getDb, nutritionGoal } from '@nori/db'
import type { NutritionGoal, NutritionGoalInput } from '@nori/shared'

export async function getGoal(userId: string): Promise<NutritionGoal | undefined> {
  const [row] = await getDb().select().from(nutritionGoal).where(eq(nutritionGoal.userId, userId))
  return row && { dailyCalorieTargetKcal: row.dailyCalorieTargetKcal }
}

export async function setGoal(
  userId: string,
  { dailyCalorieTargetKcal }: NutritionGoalInput,
): Promise<NutritionGoal> {
  const values = { dailyCalorieTargetKcal, eligibilityConfirmedAt: new Date() }
  await getDb()
    .insert(nutritionGoal)
    .values({ userId, ...values })
    .onConflictDoUpdate({
      target: nutritionGoal.userId,
      set: { ...values, updatedAt: new Date() },
    })
  return { dailyCalorieTargetKcal }
}

export async function deleteGoal(userId: string) {
  await getDb().delete(nutritionGoal).where(eq(nutritionGoal.userId, userId))
}
