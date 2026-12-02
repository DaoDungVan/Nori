import { moodUpdateSchema } from '@nori/shared'
import { authed, isId, notFound, readJson } from '../../../../server/http'
import { deleteMood, updateMood } from '../../../../server/wellbeing/moods'

type Context = { params: Promise<{ id: string }> }

export const PATCH = authed<Context>(async (request, userId, { params }) => {
  const { id } = await params
  const changes = await readJson(request, moodUpdateSchema)
  const mood = isId(id) ? await updateMood(userId, id, changes) : undefined
  return mood ? Response.json(mood) : notFound()
})

export const DELETE = authed<Context>(async (_request, userId, { params }) => {
  const { id } = await params
  const deleted = isId(id) && (await deleteMood(userId, id))
  return deleted ? new Response(null, { status: 204 }) : notFound()
})
