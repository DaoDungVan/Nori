import type { ApiError } from '@nori/shared'
import { z } from 'zod'
import { getAuth } from './auth'

const STATUS: Record<ApiError['code'], number> = {
  unauthorized: 401,
  invalid_input: 400,
  not_found: 404,
  internal_error: 500,
}

export function fail(code: ApiError['code'], message: string) {
  const body: ApiError = { code, message }
  return Response.json(body, { status: STATUS[code] })
}

export const notFound = () => fail('not_found', 'Not found')

class InvalidInput extends Error {}

/** Throws a 400 error when `value` does not match. Values are never echoed. */
export function parse<T extends z.ZodType>(schema: T, value: unknown): z.infer<T> {
  const result = schema.safeParse(value)
  if (result.success) return result.data
  const fields = result.error.issues.map((issue) => issue.path.join('.')).filter(Boolean)
  throw new InvalidInput(`Invalid input: ${[...new Set(fields)].join(', ') || 'body'}`)
}

export async function readJson<T extends z.ZodType>(request: Request, schema: T) {
  return parse(schema, await request.json().catch(() => undefined))
}

/** A record id from the URL. Anything that is not a UUID cannot exist. */
export const isId = (value: string) => z.uuid().safeParse(value).success

/**
 * Wraps a handler for signed-in users. The handler receives the id of the
 * caller and must use it in every query.
 */
export function authed<C = unknown>(
  handler: (request: Request, userId: string, context: C) => Promise<Response>,
) {
  return async (request: Request, context: C) => {
    try {
      const current = await getAuth().api.getSession({ headers: request.headers })
      if (!current) return fail('unauthorized', 'Sign in first')
      return await handler(request, current.user.id, context)
    } catch (error) {
      if (error instanceof InvalidInput) return fail('invalid_input', error.message)
      // Only the error type is logged: messages can contain user data.
      console.error('request failed:', error instanceof Error ? error.name : 'unknown')
      return fail('internal_error', 'Something went wrong')
    }
  }
}
