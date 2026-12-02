import { z } from 'zod'

// Lower bound of the daily intake ranges in the 2013 AHA/ACC/TOS adult obesity
// guideline (1200-1500 kcal for women, 1500-1800 for men):
// https://pmc.ncbi.nlm.nih.gov/articles/PMC5819889/
export const MIN_DAILY_CALORIE_TARGET_KCAL = 1200
export const MAX_DAILY_CALORIE_TARGET_KCAL = 6000

export const nutritionGoalInputSchema = z.strictObject({
  dailyCalorieTargetKcal: z
    .int()
    .min(MIN_DAILY_CALORIE_TARGET_KCAL)
    .max(MAX_DAILY_CALORIE_TARGET_KCAL),
  /**
   * The user states they are an adult, not pregnant and without an eating
   * disorder. The conditions themselves are never sent or stored.
   */
  eligibilityConfirmed: z.literal(true),
})

export const nutritionGoalSchema = z.object({
  dailyCalorieTargetKcal: z.int(),
})

export type NutritionGoalInput = z.infer<typeof nutritionGoalInputSchema>
export type NutritionGoal = z.infer<typeof nutritionGoalSchema>
