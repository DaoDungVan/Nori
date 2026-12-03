import { mealEstimateInputSchema } from '@nori/shared'
import { modelConfigured } from '../../../server/ai/gemini'
import { authed, notFound, readJson } from '../../../server/http'
import { mayUseModel } from '../../../server/nutrition/eligibility'
import { estimateMeal, estimateMealPhoto } from '../../../server/nutrition/estimate'

const offeredTo = async (userId: string) => modelConfigured() && (await mayUseModel(userId))

export const GET = authed(async (_request, userId) =>
  Response.json({ available: await offeredTo(userId) }),
)

export const POST = authed(async (request, userId) => {
  if (!(await offeredTo(userId))) return notFound()
  const input = await readJson(request, mealEstimateInputSchema)
  return Response.json(
    'text' in input ? await estimateMeal(input.text) : await estimateMealPhoto(input.image),
  )
})
