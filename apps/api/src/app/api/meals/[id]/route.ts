import { mealUpdateSchema } from '@nori/shared'
import { authed, isId, notFound, readJson } from '../../../../server/http'
import { deleteMeal, updateMeal } from '../../../../server/nutrition/meals'

type Context = { params: Promise<{ id: string }> }

export const PATCH = authed<Context>(async (request, userId, { params }) => {
  const { id } = await params
  const changes = await readJson(request, mealUpdateSchema)
  const meal = isId(id) ? await updateMeal(userId, id, changes) : undefined
  return meal ? Response.json(meal) : notFound()
})

export const DELETE = authed<Context>(async (_request, userId, { params }) => {
  const { id } = await params
  const deleted = isId(id) && (await deleteMeal(userId, id))
  return deleted ? new Response(null, { status: 204 }) : notFound()
})
