import { nutritionGoalInputSchema } from '@nori/shared'
import { authed, notFound, readJson } from '../../../server/http'
import { deleteGoal, getGoal, setGoal } from '../../../server/nutrition/goal'

export const GET = authed(async (_request, userId) => {
  const goal = await getGoal(userId)
  return goal ? Response.json(goal) : notFound()
})

export const PUT = authed(async (request, userId) => {
  const input = await readJson(request, nutritionGoalInputSchema)
  return Response.json(await setGoal(userId, input))
})

export const DELETE = authed(async (_request, userId) => {
  await deleteGoal(userId)
  return new Response(null, { status: 204 })
})
