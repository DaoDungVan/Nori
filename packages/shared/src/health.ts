import { z } from 'zod'

export const healthSchema = z.object({
  status: z.enum(['ok', 'error']),
  database: z.enum(['connected', 'unreachable']).optional(),
})

export type Health = z.infer<typeof healthSchema>
