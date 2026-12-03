import { getProfile } from '../body/profile'

/** Why this target must not be saved, from the stored measurements. */
export async function goalRefusal(userId: string, kcal: number): Promise<string | undefined> {
  const estimate = (await getProfile(userId))?.estimate
  if (estimate?.limit === 'under_age') return 'No calorie target under 18'
  const maintain = estimate?.maintainTargetKcal
  if (estimate?.limit === 'underweight' && maintain != null && kcal < maintain) {
    return 'No deficit when underweight'
  }
  return undefined
}

/**
 * The model's terms need an adult. Only a birth year is known, so the year
 * someone turns 18 does not count yet.
 */
export const isSureAdult = (birthYear: number) => new Date().getFullYear() - birthYear > 18

export async function mayUseModel(userId: string): Promise<boolean> {
  const profile = await getProfile(userId)
  return profile !== undefined && isSureAdult(profile.birthYear)
}
