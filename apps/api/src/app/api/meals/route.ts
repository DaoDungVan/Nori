import { mealInputSchema, rangeSchema } from '@nori/shared'
import { authed, parse, readJson } from '../../../server/http'
import { createMeal, listMeals } from '../../../server/nutrition/meals'

export const GET = authed(async (request, userId) => {
  const range = parse(rangeSchema, Object.fromEntries(new URL(request.url).searchParams))
  return Response.json({ items: await listMeals(userId, range) })
})

export const POST = authed(async (request, userId) => {
  const input = await readJson(request, mealInputSchema)
  return Response.json(await createMeal(userId, input), { status: 201 })
})
