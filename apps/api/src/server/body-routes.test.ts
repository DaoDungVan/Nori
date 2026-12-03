import { afterAll, beforeAll, describe, expect, test } from 'bun:test'
import { useTestDb } from '@nori/db/testing'
import type { BodyProfileInput } from '@nori/shared'
import { POST as authPost } from '../app/api/auth/[...all]/route'
import { DELETE, GET, PUT } from '../app/api/body-profile/route'
import { resetAuth } from './auth'
import { estimateEnergy } from './body/energy'

const URL = 'http://localhost:4000/api/body-profile'
const YEAR = 2026
const ADULT: BodyProfileInput = {
  heightCm: 170,
  weightKg: 65,
  birthYear: YEAR - 22,
  sex: 'male',
  activityLevel: 'mostly_sitting',
}

describe('energy estimate', () => {
  test('follows Mifflin-St Jeor and takes 500 off to lose', () => {
    expect(estimateEnergy(ADULT, YEAR)).toEqual({
      restingKcal: 1608,
      dailyBurnKcal: 1929,
      loseTargetKcal: 1430,
      maintainTargetKcal: 1930,
      limit: null,
      bmi: 22.4,
      weightBand: 'within',
      referenceWeightKg: { min: 54, max: 66 },
    })
    expect(estimateEnergy({ ...ADULT, sex: 'female' }, YEAR).restingKcal).toBe(1442)
  })

  test('never offers a target under the floor', () => {
    const small = { ...ADULT, heightCm: 150, weightKg: 48, sex: 'female' as const }
    expect(estimateEnergy(small, YEAR).loseTargetKcal).toBe(1200)
  })

  test('offers no deficit when underweight', () => {
    const thin = estimateEnergy({ ...ADULT, weightKg: 50 }, YEAR)
    expect(thin.limit).toBe('underweight')
    expect(thin.loseTargetKcal).toBeNull()
  })

  test('sets the weight band at 18.5 and 23', () => {
    const band = (weightKg: number) => estimateEnergy({ ...ADULT, weightKg }, YEAR).weightBand
    expect([53, 54, 66, 67].map(band)).toEqual(['under', 'within', 'within', 'above'])
  })

  test('offers no numbers to a child', () => {
    expect(estimateEnergy({ ...ADULT, birthYear: YEAR - 17 }, YEAR)).toEqual({
      restingKcal: null,
      dailyBurnKcal: null,
      loseTargetKcal: null,
      maintainTargetKcal: null,
      limit: 'under_age',
      bmi: null,
      weightBand: null,
      referenceWeightKg: null,
    })
  })
})

describe('body profile route', () => {
  let close: () => Promise<void>
  let alice: string
  let bob: string

  beforeAll(async () => {
    process.env.BETTER_AUTH_SECRET = 'test-only-secret-'.repeat(3)
    resetAuth()
    close = await useTestDb()
    alice = await signUp('alice@example.test')
    bob = await signUp('bob@example.test')
  })

  afterAll(async () => {
    resetAuth()
    await close()
  })

  function request(token?: string, method = 'GET', body?: unknown, url = URL) {
    return new Request(url, {
      method,
      headers: {
        'content-type': 'application/json',
        ...(token && { authorization: `Bearer ${token}` }),
      },
      ...(body !== undefined && { body: JSON.stringify(body) }),
    })
  }

  async function signUp(email: string) {
    const body = { name: 'Test', email, password: 'test-password-123' }
    const url = 'http://localhost:4000/api/auth/sign-up/email'
    const response = await authPost(request(undefined, 'POST', body, url))
    const token = response.headers.get('set-auth-token')
    if (!token) throw new Error('no bearer token')
    return token
  }

  const input = { ...ADULT, weightKg: 65.3 }

  test('needs a signed-in user', async () => {
    expect((await GET(request(), {})).status).toBe(401)
    expect((await PUT(request(undefined, 'PUT', input), {})).status).toBe(401)
  })

  test('keeps one profile per user, seen only by its owner', async () => {
    expect((await GET(request(alice), {})).status).toBe(404)
    expect((await PUT(request(alice, 'PUT', input), {})).status).toBe(200)
    await PUT(request(alice, 'PUT', { ...input, weightKg: 64.1 }), {})

    const saved = await (await GET(request(alice), {})).json()
    expect(saved).toMatchObject({ heightCm: 170, weightKg: 64.1 })
    expect(saved.estimate.dailyBurnKcal).toBeGreaterThan(1000)

    expect((await GET(request(bob), {})).status).toBe(404)
    expect((await DELETE(request(bob, 'DELETE'), {})).status).toBe(204)
    expect((await GET(request(alice), {})).status).toBe(200)

    await DELETE(request(alice, 'DELETE'), {})
    expect((await GET(request(alice), {})).status).toBe(404)
  })

  test('rejects values outside the limits', async () => {
    for (const bad of [{ heightCm: 99 }, { weightKg: 301 }, { birthYear: 3000 }, { sex: 'x' }]) {
      const response = await PUT(request(alice, 'PUT', { ...input, ...bad }), {})
      expect(response.status).toBe(400)
    }
  })
})
