import { moodInputSchema, rangeSchema } from '@nori/shared'
import { authed, parse, readJson } from '../../../server/http'
import { createMood, listMoods } from '../../../server/wellbeing/moods'

export const GET = authed(async (request, userId) => {
  const range = parse(rangeSchema, Object.fromEntries(new URL(request.url).searchParams))
  return Response.json({ items: await listMoods(userId, range) })
})

export const POST = authed(async (request, userId) => {
  const input = await readJson(request, moodInputSchema)
  return Response.json(await createMood(userId, input), { status: 201 })
})
