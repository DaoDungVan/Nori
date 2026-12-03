import { z } from 'zod'

export const sexSchema = z.enum(['female', 'male'])

/** Daily life without workouts, which are logged and added on their own. */
export const activityLevelSchema = z.enum(['mostly_sitting', 'on_feet', 'physical_work'])

export const bodyProfileInputSchema = z.strictObject({
  heightCm: z.int().min(100).max(250),
  weightKg: z.number().min(25).max(300),
  birthYear: z
    .int()
    .min(1900)
    .refine((year) => year <= new Date().getFullYear(), 'Not in the future'),
  /** Used only by the resting energy formula. */
  sex: sexSchema,
  activityLevel: activityLevelSchema,
})

/** All estimates. A null number is one that must not be offered. */
export const energyEstimateSchema = z.object({
  restingKcal: z.int().nullable(),
  dailyBurnKcal: z.int().nullable(),
  loseTargetKcal: z.int().nullable(),
  maintainTargetKcal: z.int().nullable(),
  limit: z.enum(['under_age', 'underweight']).nullable(),
  /** Weight over height squared, cut to one decimal. Adults only. */
  bmi: z.number().nullable(),
  weightBand: z.enum(['under', 'within', 'above']).nullable(),
  /** Whole kilograms that fall within the band for this height. */
  referenceWeightKg: z.object({ min: z.int(), max: z.int() }).nullable(),
})

export const bodyProfileSchema = z.object({
  ...bodyProfileInputSchema.shape,
  estimate: energyEstimateSchema,
})

/** A day described in the user's words, for a model to place on a level. */
export const activityGuessInputSchema = z.strictObject({
  text: z.string().trim().min(2).max(100),
  /** The model's terms need an adult. */
  birthYear: z.int().min(1900),
})

export const activityGuessSchema = z.object({ level: activityLevelSchema.nullable() })

export type ActivityGuess = z.infer<typeof activityGuessSchema>
export type Sex = z.infer<typeof sexSchema>
export type ActivityLevel = z.infer<typeof activityLevelSchema>
export type BodyProfileInput = z.infer<typeof bodyProfileInputSchema>
export type EnergyEstimate = z.infer<typeof energyEstimateSchema>
export type BodyProfile = z.infer<typeof bodyProfileSchema>
