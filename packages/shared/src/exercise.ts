import { z } from 'zod'
import { dateTimeSchema, noteSchema } from './common'

export const muscleGroupSchema = z.enum([
  'chest',
  'back',
  'shoulders',
  'arms',
  'core',
  'glutes',
  'legs',
])

const muscleGroupsSchema = z
  .array(muscleGroupSchema)
  .max(muscleGroupSchema.options.length)
  .refine((groups) => new Set(groups).size === groups.length, 'No duplicates')

const fields = {
  activity: z.string().trim().min(1).max(120),
  durationMinutes: z.int().min(1).max(1440),
  /** An optional estimate. */
  caloriesBurnedKcal: z.int().min(0).max(10000).nullable(),
  performedAt: dateTimeSchema,
  /** Picked by the user, used to draw the body figure. */
  muscleGroups: muscleGroupsSchema,
  note: noteSchema,
}

export const exerciseInputSchema = z.strictObject({
  ...fields,
  caloriesBurnedKcal: fields.caloriesBurnedKcal.default(null),
  muscleGroups: muscleGroupsSchema.default([]),
  note: noteSchema.default(null),
})

export const exerciseUpdateSchema = z
  .strictObject(fields)
  .partial()
  .refine((value) => Object.keys(value).length > 0, 'Nothing to update')

export const exerciseSchema = z.object({ id: z.uuid(), ...fields })

export type MuscleGroup = z.infer<typeof muscleGroupSchema>
export type ExerciseInput = z.infer<typeof exerciseInputSchema>
export type ExerciseUpdate = z.infer<typeof exerciseUpdateSchema>
export type Exercise = z.infer<typeof exerciseSchema>
