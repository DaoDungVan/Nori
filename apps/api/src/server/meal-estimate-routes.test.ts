import { afterAll, beforeAll, describe, expect, test } from 'bun:test'
import { useTestDb } from '@nori/db/testing'
import { POST as guessLevel } from '../app/api/activity-level/route'
import { POST as authPost } from '../app/api/auth/[...all]/route'
import { PUT as putBody } from '../app/api/body-profile/route'
import { GET, POST } from '../app/api/meal-estimate/route'
import { PUT as putGoal } from '../app/api/nutrition-goal/route'
import { resetAuth } from './auth'

const BASE = 'http://localhost:4000/api'
const YEAR = new Date().getFullYear()
const BODY = {
  heightCm: 170,
  weightKg: 65,
  birthYear: YEAR - 25,
  sex: 'male',
  activityLevel: 'mostly_sitting',
}
const realFetch = globalThis.fetch
const sent: string[] = []

let close: () => Promise<void>
let adult: string
let child: string
let thin: string

function request(path: string, token?: string, method = 'GET', body?: unknown) {
  return new Request(`${BASE}/${path}`, {
    method,
    headers: {
      'content-type': 'application/json',
      ...(token && { authorization: `Bearer ${token}` }),
    },
    ...(body !== undefined && { body: JSON.stringify(body) }),
  })
}

async function signUp(email: string, body: object) {
  const account = { name: 'Test', email, password: 'test-password-123' }
  const response = await authPost(request('auth/sign-up/email', undefined, 'POST', account))
  const token = response.headers.get('set-auth-token')
  if (!token) throw new Error('no bearer token')
  await putBody(request('body-profile', token, 'PUT', { ...BODY, ...body }), {})
  return token
}

/** Stands in for the model. */
function answer(status: number, text: string) {
  globalThis.fetch = (async (_url: unknown, init?: RequestInit) => {
    sent.push(String(init?.body))
    return Response.json({ candidates: [{ content: { parts: [{ text }] } }] }, { status })
  }) as unknown as typeof fetch
}

beforeAll(async () => {
  process.env.BETTER_AUTH_SECRET = 'test-only-secret-'.repeat(3)
  resetAuth()
  close = await useTestDb()
  adult = await signUp('adult@example.test', {})
  child = await signUp('child@example.test', { birthYear: YEAR - 15 })
  thin = await signUp('thin@example.test', { weightKg: 48 })
})

afterAll(async () => {
  globalThis.fetch = realFetch
  delete process.env.GEMINI_API_KEY
  resetAuth()
  await close()
})

const ask = (token: string, text = '1 tô phở') =>
  POST(request('meal-estimate', token, 'POST', { text }), {})
const offered = async (token: string) =>
  (await (await GET(request('meal-estimate', token), {})).json()).available

describe('meal estimate', () => {
  test('is off without a key', async () => {
    delete process.env.GEMINI_API_KEY
    expect(await offered(adult)).toBe(false)
    expect((await ask(adult)).status).toBe(404)
  })

  test('is for signed-in adults only', async () => {
    process.env.GEMINI_API_KEY = 'test-key'
    expect((await GET(request('meal-estimate'), {})).status).toBe(401)
    expect(await offered(adult)).toBe(true)
    expect(await offered(child)).toBe(false)
    expect((await ask(child)).status).toBe(404)
  })

  test('answers with the items and sends only the sentence', async () => {
    process.env.GEMINI_API_KEY = 'test-key'
    answer(200, '{"items":[{"name":"1 tô phở","caloriesKcal":450}]}')
    const response = await ask(adult)
    expect(await response.json()).toEqual({ items: [{ name: '1 tô phở', caloriesKcal: 450 }] })
    expect(sent.at(-1)).toContain('1 tô phở')
    expect(sent.at(-1)).not.toContain('adult@example.test')
  })

  test('fails cleanly on a bad answer', async () => {
    process.env.GEMINI_API_KEY = 'test-key'
    answer(200, 'not json')
    expect((await ask(adult)).status).toBe(500)
    answer(429, '')
    expect((await ask(adult)).status).toBe(500)
    expect((await ask(adult, 'a')).status).toBe(400)
  })
})

describe('activity guess', () => {
  const guess = (token: string, birthYear: number) =>
    guessLevel(request('activity-level', token, 'POST', { text: 'chạy giao hàng', birthYear }), {})

  test('places a described day on a level, for adults with a key', async () => {
    process.env.GEMINI_API_KEY = 'test-key'
    answer(200, '{"level":"on_feet"}')
    expect(await (await guess(adult, YEAR - 25)).json()).toEqual({ level: 'on_feet' })
    expect(sent.at(-1)).toContain('chạy giao hàng')
    expect(sent.at(-1)).not.toContain(String(YEAR - 25))

    answer(200, '{"level":null}')
    expect(await (await guess(adult, YEAR - 25)).json()).toEqual({ level: null })
    expect((await guess(adult, YEAR - 18)).status).toBe(404)
    delete process.env.GEMINI_API_KEY
    expect((await guess(adult, YEAR - 25)).status).toBe(404)
  })
})

describe('calorie target limits', () => {
  const set = async (token: string, kcal: number) => {
    const body = { dailyCalorieTargetKcal: kcal, eligibilityConfirmed: true }
    return (await putGoal(request('nutrition-goal', token, 'PUT', body), {})).status
  }

  test('refuses a child, and a deficit for a low weight', async () => {
    expect(await set(child, 2000)).toBe(400)
    expect(await set(thin, 1200)).toBe(400)
    expect(await set(thin, 3000)).toBe(200)
    expect(await set(adult, 1500)).toBe(200)
  })
})
