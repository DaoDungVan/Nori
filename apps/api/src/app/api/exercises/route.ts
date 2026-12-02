import { exerciseInputSchema, rangeSchema } from '@nori/shared'
import { createExercise, listExercises } from '../../../server/exercise/exercises'
import { authed, parse, readJson } from '../../../server/http'

export const GET = authed(async (request, userId) => {
  const range = parse(rangeSchema, Object.fromEntries(new URL(request.url).searchParams))
  return Response.json({ items: await listExercises(userId, range) })
})

export const POST = authed(async (request, userId) => {
  const input = await readJson(request, exerciseInputSchema)
  return Response.json(await createExercise(userId, input), { status: 201 })
})
