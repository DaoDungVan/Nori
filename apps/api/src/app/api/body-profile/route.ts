import { bodyProfileInputSchema } from '@nori/shared'
import { deleteProfile, getProfile, setProfile } from '../../../server/body/profile'
import { authed, notFound, readJson } from '../../../server/http'

export const GET = authed(async (_request, userId) => {
  const profile = await getProfile(userId)
  return profile ? Response.json(profile) : notFound()
})

export const PUT = authed(async (request, userId) => {
  const input = await readJson(request, bodyProfileInputSchema)
  return Response.json(await setProfile(userId, input))
})

export const DELETE = authed(async (_request, userId) => {
  await deleteProfile(userId)
  return new Response(null, { status: 204 })
})
