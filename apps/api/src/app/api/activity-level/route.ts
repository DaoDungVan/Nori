import { activityGuessInputSchema } from '@nori/shared'
import { modelConfigured } from '../../../server/ai/gemini'
import { guessActivity } from '../../../server/body/activity'
import { authed, notFound, readJson } from '../../../server/http'
import { isSureAdult } from '../../../server/nutrition/eligibility'

// The birth year comes with the request: this runs before a profile is saved.
export const POST = authed(async (request) => {
  const { text, birthYear } = await readJson(request, activityGuessInputSchema)
  if (!modelConfigured() || !isSureAdult(birthYear)) return notFound()
  return Response.json(await guessActivity(text))
})
