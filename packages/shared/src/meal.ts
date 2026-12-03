import { z } from 'zod'
import { dateTimeSchema, noteSchema } from './common'

export const mealTypeSchema = z.enum(['breakfast', 'lunch', 'dinner', 'snack'])

const fields = {
  mealType: mealTypeSchema,
  name: z.string().trim().min(1).max(120),
  /** An estimate entered by the user. */
  caloriesKcal: z.int().min(0).max(10000),
  eatenAt: dateTimeSchema,
  note: noteSchema,
}

export const mealInputSchema = z.strictObject({ ...fields, note: noteSchema.default(null) })

export const mealUpdateSchema = z
  .strictObject(fields)
  .partial()
  .refine((value) => Object.keys(value).length > 0, 'Nothing to update')

export const mealSchema = z.object({ id: z.uuid(), ...fields, hasPhoto: z.boolean() })

export type MealInput = z.infer<typeof mealInputSchema>
export type MealUpdate = z.infer<typeof mealUpdateSchema>
export type Meal = z.infer<typeof mealSchema>
