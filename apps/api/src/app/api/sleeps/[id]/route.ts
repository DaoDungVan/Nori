import { sleepInputSchema } from '@nori/shared'
import { authed, isId, notFound, readJson } from '../../../../server/http'
import { deleteSleep, updateSleep } from '../../../../server/wellbeing/sleeps'

type Context = { params: Promise<{ id: string }> }

export const PATCH = authed<Context>(async (request, userId, { params }) => {
  const { id } = await params
  const changes = await readJson(request, sleepInputSchema)
  const sleep = isId(id) ? await updateSleep(userId, id, changes) : undefined
  return sleep ? Response.json(sleep) : notFound()
})

export const DELETE = authed<Context>(async (_request, userId, { params }) => {
  const { id } = await params
  const deleted = isId(id) && (await deleteSleep(userId, id))
  return deleted ? new Response(null, { status: 204 }) : notFound()
})
