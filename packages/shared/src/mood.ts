import { z } from 'zod'
import { dateTimeSchema, noteSchema } from './common'

const fields = {
  /** 1 is very bad, 5 very good. */
  mood: z.int().min(1).max(5),
  loggedAt: dateTimeSchema,
  note: noteSchema,
}

export const moodInputSchema = z.strictObject({ ...fields, note: noteSchema.default(null) })

export const moodUpdateSchema = z
  .strictObject(fields)
  .partial()
  .refine((value) => Object.keys(value).length > 0, 'Nothing to update')

export const moodSchema = z.object({ id: z.uuid(), ...fields })

export type MoodInput = z.infer<typeof moodInputSchema>
export type MoodUpdate = z.infer<typeof moodUpdateSchema>
export type Mood = z.infer<typeof moodSchema>
