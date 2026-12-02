import { afterAll, beforeAll, describe, expect, test } from 'bun:test'
import { useTestDb } from '@nori/db/testing'
import { POST as authPost } from '../app/api/auth/[...all]/route'
import { PATCH as editExercise, DELETE as removeExercise } from '../app/api/exercises/[id]/route'
import { POST as addExercise, GET as exercises } from '../app/api/exercises/route'
import { PATCH as editMeal, DELETE as removeMeal } from '../app/api/meals/[id]/route'
import { POST as addMeal, GET as meals } from '../app/api/meals/route'
import { GET as goal, PUT as putGoal } from '../app/api/nutrition-goal/route'
import { resetAuth } from './auth'

const BASE = 'http://localhost:4000/api'
const RANGE = 'from=2026-12-01T00:00:00%2B07:00&to=2026-12-02T00:00:00%2B07:00'
const MEAL = {
  mealType: 'lunch',
  name: 'Cơm gà',
  caloriesKcal: 650,
  eatenAt: '2026-12-01T12:00:00+07:00',
}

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

/** Signs up the way the mobile app does and returns the bearer token. */
async function signUp(email: string) {
  const response = await authPost(
    new Request(`${BASE}/auth/sign-up/email`, {
      method: 'POST',
      headers: { 'content-type': 'application/json' },
      body: JSON.stringify({ name: 'Test', email, password: 'test-password-123' }),
    }),
  )
  expect(response.status).toBe(200)
  const token = response.headers.get('set-auth-token')
  if (!token) throw new Error('no bearer token')
  return token
}

function request(path: string, token?: string, method = 'GET', body?: unknown) {
  return new Request(`${BASE}${path}`, {
    method,
    headers: {
      'content-type': 'application/json',
      ...(token && { authorization: `Bearer ${token}` }),
    },
    ...(body !== undefined && { body: JSON.stringify(body) }),
  })
}

const params = (id: string) => ({ params: Promise.resolve({ id }) })

async function listed(token: string) {
  const response = await meals(request(`/meals?${RANGE}`, token), undefined)
  return ((await response.json()) as { items: { id: string; name: string }[] }).items
}

describe('meals', () => {
  test('need a signed-in user', async () => {
    const response = await meals(request(`/meals?${RANGE}`), undefined)
    expect(response.status).toBe(401)
    const forged = await meals(request(`/meals?${RANGE}`, 'not-a-token'), undefined)
    expect(forged.status).toBe(401)
  })

  test('are stored and are private to their owner', async () => {
    const created = await addMeal(request('/meals', alice, 'POST', MEAL), undefined)
    expect(created.status).toBe(201)
    const { id } = (await created.json()) as { id: string }

    expect(await listed(alice)).toHaveLength(1)
    expect(await listed(bob)).toHaveLength(0)

    const stolen = await editMeal(
      request(`/meals/${id}`, bob, 'PATCH', { name: 'changed' }),
      params(id),
    )
    expect(stolen.status).toBe(404)
    const removed = await removeMeal(request(`/meals/${id}`, bob, 'DELETE'), params(id))
    expect(removed.status).toBe(404)
    expect((await listed(alice))[0]?.name).toBe('Cơm gà')

    const edited = await editMeal(
      request(`/meals/${id}`, alice, 'PATCH', { caloriesKcal: 700 }),
      params(id),
    )
    expect(await edited.json()).toMatchObject({ name: 'Cơm gà', caloriesKcal: 700 })
    const own = await removeMeal(request(`/meals/${id}`, alice, 'DELETE'), params(id))
    expect(own.status).toBe(204)
    expect(await listed(alice)).toHaveLength(0)
  })

  test('reject bad input without echoing it', async () => {
    const response = await addMeal(
      request('/meals', alice, 'POST', { ...MEAL, caloriesKcal: -1, userId: 'someone' }),
      undefined,
    )
    expect(response.status).toBe(400)
    expect(await response.text()).not.toContain('someone')
    const bad = await removeMeal(request('/meals/1', alice, 'DELETE'), params('1'))
    expect(bad.status).toBe(404)
  })
})

test('exercises are private to their owner', async () => {
  const created = await addExercise(
    request('/exercises', alice, 'POST', {
      activity: 'Đi bộ',
      durationMinutes: 30,
      performedAt: '2026-12-01T06:00:00+07:00',
      muscleGroups: ['legs', 'glutes'],
    }),
    undefined,
  )
  expect(created.status).toBe(201)
  const { id, muscleGroups } = (await created.json()) as { id: string; muscleGroups: string[] }
  expect(muscleGroups).toEqual(['legs', 'glutes'])

  const other = await exercises(request(`/exercises?${RANGE}`, bob), undefined)
  expect(await other.json()).toEqual({ items: [] })
  const removed = await removeExercise(request(`/exercises/${id}`, bob, 'DELETE'), params(id))
  expect(removed.status).toBe(404)

  const edit = (token: string) =>
    editExercise(request(`/exercises/${id}`, token, 'PATCH', { durationMinutes: 45 }), params(id))
  expect((await edit(bob)).status).toBe(404)
  expect(await (await edit(alice)).json()).toMatchObject({
    durationMinutes: 45,
    muscleGroups: ['legs', 'glutes'],
  })
})

test('muscle groups are optional and must be known and unique', async () => {
  const add = (muscleGroups?: string[]) =>
    addExercise(
      request('/exercises', bob, 'POST', {
        activity: 'Yoga',
        durationMinutes: 20,
        performedAt: '2026-12-01T07:00:00+07:00',
        ...(muscleGroups && { muscleGroups }),
      }),
      undefined,
    )

  expect(await (await add()).json()).toMatchObject({ muscleGroups: [] })
  expect((await add(['wings'])).status).toBe(400)
  expect((await add(['legs', 'legs'])).status).toBe(400)
})

test('a calorie target has a safe lower bound and belongs to one user', async () => {
  const put = (token: string, body: unknown) =>
    putGoal(request('/nutrition-goal', token, 'PUT', body), undefined)

  expect(
    (await put(alice, { dailyCalorieTargetKcal: 900, eligibilityConfirmed: true })).status,
  ).toBe(400)
  expect((await put(alice, { dailyCalorieTargetKcal: 1600 })).status).toBe(400)
  expect(
    (await put(alice, { dailyCalorieTargetKcal: 1600, eligibilityConfirmed: true })).status,
  ).toBe(200)

  const mine = await goal(request('/nutrition-goal', alice), undefined)
  expect(await mine.json()).toEqual({ dailyCalorieTargetKcal: 1600 })
  const theirs = await goal(request('/nutrition-goal', bob), undefined)
  expect(theirs.status).toBe(404)
})
