import { mealEstimateInputSchema } from '@nori/shared'
import { modelConfigured } from '../../../server/ai/gemini'
import { authed, notFound, readJson } from '../../../server/http'
import { mayUseModel } from '../../../server/nutrition/eligibility'
import { estimateMeal } from '../../../server/nutrition/estimate'

const offeredTo = async (userId: string) => modelConfigured() && (await mayUseModel(userId))

export const GET = authed(async (_request, userId) =>
  Response.json({ available: await offeredTo(userId) }),
)

export const POST = authed(async (request, userId) => {
  if (!(await offeredTo(userId))) return notFound()
  const { text } = await readJson(request, mealEstimateInputSchema)
  return Response.json(await estimateMeal(text))
})
