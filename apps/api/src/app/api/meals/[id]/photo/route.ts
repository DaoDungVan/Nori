import { mealPhotoSchema } from '@nori/shared'
import { authed, isId, notFound, readJson } from '../../../../../server/http'
import { deletePhoto, readPhoto, savePhoto } from '../../../../../server/nutrition/photos'

type Context = { params: Promise<{ id: string }> }

const done = () => new Response(null, { status: 204 })

export const GET = authed<Context>(async (_request, userId, { params }) => {
  const { id } = await params
  const image = isId(id) ? await readPhoto(userId, id) : undefined
  return image ? Response.json({ image }) : notFound()
})

export const PUT = authed<Context>(async (request, userId, { params }) => {
  const { id } = await params
  const { image } = await readJson(request, mealPhotoSchema)
  return isId(id) && (await savePhoto(userId, id, image)) ? done() : notFound()
})

export const DELETE = authed<Context>(async (_request, userId, { params }) => {
  const { id } = await params
  return isId(id) && (await deletePhoto(userId, id)) ? done() : notFound()
})
