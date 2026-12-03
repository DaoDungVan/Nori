import { z } from 'zod'

/** What the user says they ate or drank. Nothing else is sent to the model. */
export const mealEstimateInputSchema = z.strictObject({
  text: z.string().trim().min(3).max(300),
})

/** A model's guess, shown for the user to change before saving. */
export const mealEstimateSchema = z.object({
  items: z
    .array(
      z.object({
        name: z.string().trim().min(1).max(80),
        caloriesKcal: z.int().min(0).max(5000),
      }),
    )
    .max(12),
})

export type MealEstimate = z.infer<typeof mealEstimateSchema>
