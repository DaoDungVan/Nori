import { bodyProfile, eq, getDb } from '@nori/db'
import type { BodyProfile, BodyProfileInput } from '@nori/shared'
import { estimateEnergy } from './energy'

const withEstimate = (profile: BodyProfileInput): BodyProfile => ({
  ...profile,
  estimate: estimateEnergy(profile, new Date().getFullYear()),
})

export async function getProfile(userId: string): Promise<BodyProfile | undefined> {
  const [row] = await getDb().select().from(bodyProfile).where(eq(bodyProfile.userId, userId))
  if (!row) return undefined
  const { heightCm, weightKg, birthYear, sex, activityLevel } = row
  // The column holds single precision; one decimal is what was entered.
  const weight = Math.round(weightKg * 10) / 10
  return withEstimate({ heightCm, weightKg: weight, birthYear, sex, activityLevel })
}

export async function setProfile(userId: string, input: BodyProfileInput): Promise<BodyProfile> {
  const values = { ...input, weightKg: Math.round(input.weightKg * 10) / 10 }
  await getDb()
    .insert(bodyProfile)
    .values({ userId, ...values })
    .onConflictDoUpdate({
      target: bodyProfile.userId,
      set: { ...values, updatedAt: new Date() },
    })
  return withEstimate(values)
}

export async function deleteProfile(userId: string) {
  await getDb().delete(bodyProfile).where(eq(bodyProfile.userId, userId))
}
