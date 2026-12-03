import { afterAll, beforeAll, describe, expect, test } from 'bun:test'
import { useTestDb } from '@nori/db/testing'
import { POST as authPost } from '../app/api/auth/[...all]/route'
import { PUT as putBody } from '../app/api/body-profile/route'
import { POST as estimate } from '../app/api/meal-estimate/route'
import { DELETE, GET, PUT } from '../app/api/meals/[id]/photo/route'
import { DELETE as deleteMeal } from '../app/api/meals/[id]/route'
import { POST as addMeal, GET as listMeals } from '../app/api/meals/route'
import { resetAuth } from './auth'

const BASE = 'http://localhost:4000/api'
const JPEG = '/9j/4AAQSkZJRgABAQ=='
const realFetch = globalThis.fetch

let close: () => Promise<void>
let owner: string
let other: string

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

async function signUp(email: string) {
  const account = { name: 'Test', email, password: 'test-password-123' }
  const response = await authPost(request('auth/sign-up/email', undefined, 'POST', account))
  const token = response.headers.get('set-auth-token')
  if (!token) throw new Error('no bearer token')
  return token
}

const at = (id: string) => ({ params: Promise.resolve({ id }) })

async function newMeal(token: string): Promise<string> {
  const meal = {
    mealType: 'lunch',
    name: 'phở',
    caloriesKcal: 450,
    eatenAt: '2026-12-03T05:00:00.000Z',
  }
  return (await (await addMeal(request('meals', token, 'POST', meal), {})).json()).id
}

const put = (token: string, id: string, image = JPEG) =>
  PUT(request(`meals/${id}/photo`, token, 'PUT', { image }), at(id))
const get = (token: string | undefined, id: string) =>
  GET(request(`meals/${id}/photo`, token), at(id))
const hasPhoto = async (token: string) => {
  const range = 'from=2026-12-03T00:00:00Z&to=2026-12-04T00:00:00Z'
  const body = await (await listMeals(request(`meals?${range}`, token), {})).json()
  return body.items.map((meal: { hasPhoto: boolean }) => meal.hasPhoto)
}

beforeAll(async () => {
  process.env.BETTER_AUTH_SECRET = 'test-only-secret-'.repeat(3)
  resetAuth()
  close = await useTestDb()
  owner = await signUp('owner@example.test')
  other = await signUp('other@example.test')
})

afterAll(async () => {
  globalThis.fetch = realFetch
  delete process.env.GEMINI_API_KEY
  resetAuth()
  await close()
})

describe('meal photo', () => {
  test('is kept, replaced and removed by the owner only', async () => {
    const id = await newMeal(owner)
    expect(await hasPhoto(owner)).toEqual([false])
    expect((await put(owner, id)).status).toBe(204)
    expect(await hasPhoto(owner)).toEqual([true])
    expect((await put(owner, id, '/9j/4AAQSkZJRgAC')).status).toBe(204)
    expect(await (await get(owner, id)).json()).toEqual({ image: '/9j/4AAQSkZJRgAC' })

    expect((await get(undefined, id)).status).toBe(401)
    expect((await get(other, id)).status).toBe(404)
    expect((await put(other, id)).status).toBe(404)
    const remove = (token: string) => DELETE(request(`meals/${id}/photo`, token, 'DELETE'), at(id))
    expect((await remove(other)).status).toBe(404)
    expect((await remove(owner)).status).toBe(204)
    expect((await get(owner, id)).status).toBe(404)
  })

  test('goes with its meal and must be a picture', async () => {
    const id = await newMeal(owner)
    expect((await put(owner, id, 'aGVsbG8gd29ybGQ=')).status).toBe(400)
    expect((await put(owner, id, 'not base64!')).status).toBe(400)
    await put(owner, id)
    await deleteMeal(request(`meals/${id}`, owner, 'DELETE'), at(id))
    expect((await get(owner, id)).status).toBe(404)
  })

  test('can be estimated, sending only the picture to the model', async () => {
    await putBody(
      request('body-profile', owner, 'PUT', {
        heightCm: 170,
        weightKg: 65,
        birthYear: new Date().getFullYear() - 25,
        sex: 'male',
        activityLevel: 'mostly_sitting',
      }),
      {},
    )
    process.env.GEMINI_API_KEY = 'test-key'
    let sent = ''
    globalThis.fetch = (async (_url: unknown, init?: RequestInit) => {
      sent = String(init?.body)
      const text = '{"items":[{"name":"phở (1 tô)","caloriesKcal":450}]}'
      return Response.json({ candidates: [{ content: { parts: [{ text }] } }] })
    }) as unknown as typeof fetch

    const response = await estimate(request('meal-estimate', owner, 'POST', { image: JPEG }), {})
    expect(await response.json()).toEqual({
      items: [{ name: 'phở (1 tô)', caloriesKcal: 450 }],
    })
    expect(sent).toContain('"mimeType":"image/jpeg"')
    expect(sent).not.toContain('owner@example.test')
  })
})
