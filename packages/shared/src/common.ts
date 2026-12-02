import { z } from 'zod'

/** Every error response of the API has this shape. */
export const apiErrorSchema = z.object({
  code: z.enum(['unauthorized', 'invalid_input', 'not_found', 'internal_error']),
  message: z.string(),
})

export type ApiError = z.infer<typeof apiErrorSchema>

/** ISO 8601 with an offset, so that the client's time zone is never guessed. */
export const dateTimeSchema = z.iso.datetime({ offset: true })

const MAX_RANGE_MS = 31 * 24 * 60 * 60 * 1000

/** `from` is included, `to` is not. The client decides where a day starts. */
export const rangeSchema = z
  .object({ from: dateTimeSchema, to: dateTimeSchema })
  .refine(({ from, to }) => {
    const span = Date.parse(to) - Date.parse(from)
    return span > 0 && span <= MAX_RANGE_MS
  }, 'The range must be positive and at most 31 days')

export type Range = z.infer<typeof rangeSchema>

export const noteSchema = z.string().trim().max(500).nullable()
