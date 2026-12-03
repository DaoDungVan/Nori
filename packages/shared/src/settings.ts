import { z } from 'zod'
import { mealPhotoSchema } from './photo'

const names = (max: number) => z.array(z.string().max(30)).max(max)
const exerciseId = z.int().min(0).max(100000)
const reminder = z.strictObject({
  on: z.boolean(),
  hour: z.int().min(0).max(23),
  minute: z.int().min(0).max(59),
})

/**
 * What the app keeps for an account besides its records, so that it is still
 * there after a reinstall or on another phone.
 */
export const settingSchemas = {
  training_prefs: z.strictObject({
    experience: z.string().max(30),
    days: z.int().min(2).max(5),
    places: names(10),
    likes: names(20),
    needsAdvice: z.boolean(),
    sore: names(10),
  }),
  favourites: z.strictObject({ ids: z.array(exerciseId).max(300) }),
  plan: z.strictObject({
    day: z.string().max(10),
    light: z.boolean(),
    items: z.array(z.strictObject({ id: exerciseId, times: z.int().min(1).max(1000) })).max(100),
  }),
  job: z.strictObject({ job: z.string().max(40) }),
  theme: z.strictObject({ mode: z.enum(['system', 'light', 'dark']) }),
  reminders: z
    .record(z.string().max(30), reminder)
    .refine((value) => Object.keys(value).length <= 20, 'Too many reminders'),
  /** The picture of the person, shown on the profile. */
  avatar: mealPhotoSchema,
}

export type SettingKey = keyof typeof settingSchemas

export const isSettingKey = (key: string): key is SettingKey => Object.hasOwn(settingSchemas, key)
