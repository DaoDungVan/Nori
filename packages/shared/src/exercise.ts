import { z } from 'zod'
import { dateTimeSchema, noteSchema } from './common'

const fields = {
  activity: z.string().trim().min(1).max(120),
  durationMinutes: z.int().min(1).max(1440),
  /** An optional estimate. */
  caloriesBurnedKcal: z.int().min(0).max(10000).nullable(),
  performedAt: dateTimeSchema,
  note: noteSchema,
}

export const exerciseInputSchema = z.strictObject({
  ...fields,
  caloriesBurnedKcal: fields.caloriesBurnedKcal.default(null),
  note: noteSchema.default(null),
})

export const exerciseUpdateSchema = z
  .strictObject(fields)
  .partial()
  .refine((value) => Object.keys(value).length > 0, 'Nothing to update')

export const exerciseSchema = z.object({ id: z.uuid(), ...fields })

export type ExerciseInput = z.infer<typeof exerciseInputSchema>
export type ExerciseUpdate = z.infer<typeof exerciseUpdateSchema>
export type Exercise = z.infer<typeof exerciseSchema>
