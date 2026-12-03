import {
  type BodyProfileInput,
  type EnergyEstimate,
  MIN_DAILY_CALORIE_TARGET_KCAL,
} from '@nori/shared'

// Resting energy: Mifflin MD et al., Am J Clin Nutr 1990;51:241-7.
// A 500 kcal daily deficit: 2013 AHA/ACC/TOS adult obesity guideline,
// https://pmc.ncbi.nlm.nih.gov/articles/PMC5819889/
const DEFICIT_KCAL = 500
const ADULT_AGE = 18
const UNDERWEIGHT_BMI = 18.5
// 23 is the WHO public health action point for Asian adults, Lancet 2004;
// 363:157-63, https://pubmed.ncbi.nlm.nih.gov/14726171/
const RAISED_BMI = 23
const TOP_REFERENCE_BMI = 22.9

// Common rough multipliers for daily life; workouts are added separately.
const ACTIVITY = { mostly_sitting: 1.2, on_feet: 1.375, physical_work: 1.55 } as const

/** To the nearest ten, and never below the lowest target the server accepts. */
const target = (kcal: number) => Math.max(MIN_DAILY_CALORIE_TARGET_KCAL, Math.round(kcal / 10) * 10)

export function estimateEnergy(profile: BodyProfileInput, year: number): EnergyEstimate {
  const age = year - profile.birthYear
  if (age < ADULT_AGE) {
    // The formula is for adults, and no deficit is set for children.
    return {
      restingKcal: null,
      dailyBurnKcal: null,
      loseTargetKcal: null,
      maintainTargetKcal: null,
      limit: 'under_age',
      bmi: null,
      weightBand: null,
      referenceWeightKg: null,
    }
  }
  const resting =
    10 * profile.weightKg + 6.25 * profile.heightCm - 5 * age + (profile.sex === 'male' ? 5 : -161)
  const burn = resting * ACTIVITY[profile.activityLevel]
  const squareMetres = (profile.heightCm / 100) ** 2
  const bmi = profile.weightKg / squareMetres
  const underweight = bmi < UNDERWEIGHT_BMI
  const mayLose = !underweight && burn > MIN_DAILY_CALORIE_TARGET_KCAL
  return {
    restingKcal: Math.round(resting),
    dailyBurnKcal: Math.round(burn),
    loseTargetKcal: mayLose ? target(burn - DEFICIT_KCAL) : null,
    maintainTargetKcal: target(burn),
    limit: underweight ? 'underweight' : null,
    // Cut, not rounded, so the number shown never crosses into the next band.
    bmi: Math.floor(bmi * 10) / 10,
    weightBand: underweight ? 'under' : bmi < RAISED_BMI ? 'within' : 'above',
    referenceWeightKg: {
      min: Math.ceil(UNDERWEIGHT_BMI * squareMetres),
      max: Math.floor(TOP_REFERENCE_BMI * squareMetres),
    },
  }
}
