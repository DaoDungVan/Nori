import { rangeSchema, sleepInputSchema } from '@nori/shared'
import { authed, parse, readJson } from '../../../server/http'
import { createSleep, listSleeps } from '../../../server/wellbeing/sleeps'

export const GET = authed(async (request, userId) => {
  const range = parse(rangeSchema, Object.fromEntries(new URL(request.url).searchParams))
  return Response.json({ items: await listSleeps(userId, range) })
})

export const POST = authed(async (request, userId) => {
  const input = await readJson(request, sleepInputSchema)
  return Response.json(await createSleep(userId, input), { status: 201 })
})
