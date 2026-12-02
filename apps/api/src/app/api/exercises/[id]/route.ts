import { exerciseUpdateSchema } from '@nori/shared'
import { deleteExercise, updateExercise } from '../../../../server/exercise/exercises'
import { authed, isId, notFound, readJson } from '../../../../server/http'

type Context = { params: Promise<{ id: string }> }

export const PATCH = authed<Context>(async (request, userId, { params }) => {
  const { id } = await params
  const changes = await readJson(request, exerciseUpdateSchema)
  const exercise = isId(id) ? await updateExercise(userId, id, changes) : undefined
  return exercise ? Response.json(exercise) : notFound()
})

export const DELETE = authed<Context>(async (_request, userId, { params }) => {
  const { id } = await params
  const deleted = isId(id) && (await deleteExercise(userId, id))
  return deleted ? new Response(null, { status: 204 }) : notFound()
})
