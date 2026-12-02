import { z } from 'zod'
import { dateTimeSchema } from './common'

const DAY_MS = 24 * 60 * 60 * 1000

const fields = {
  bedAt: dateTimeSchema,
  /** The night belongs to the day of waking up. */
  wokeAt: dateTimeSchema,
  /** 1 is very poor, 5 very good. */
  quality: z.int().min(1).max(5),
}

/** A change sends the whole record, so that both times are always checked together. */
export const sleepInputSchema = z.strictObject(fields).refine(
  ({ bedAt, wokeAt }) => {
    const span = Date.parse(wokeAt) - Date.parse(bedAt)
    return span > 0 && span <= DAY_MS
  },
  { message: 'Waking must follow going to bed within 24 hours', path: ['wokeAt'] },
)

export const sleepSchema = z.object({ id: z.uuid(), ...fields })

export type SleepInput = z.infer<typeof sleepInputSchema>
export type Sleep = z.infer<typeof sleepSchema>
