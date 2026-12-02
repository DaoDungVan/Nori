import { afterAll, beforeAll, describe, expect, test } from 'bun:test'
import { useTestDb } from '@nori/db/testing'
import { POST as authPost } from '../app/api/auth/[...all]/route'
import { PATCH as editMood, DELETE as removeMood } from '../app/api/moods/[id]/route'
import { POST as addMood, GET as moods } from '../app/api/moods/route'
import { PATCH as editSleep, DELETE as removeSleep } from '../app/api/sleeps/[id]/route'
import { POST as addSleep, GET as sleeps } from '../app/api/sleeps/route'
import { resetAuth } from './auth'

const BASE = 'http://localhost:4000/api'
const RANGE = 'from=2026-12-01T00:00:00%2B07:00&to=2026-12-02T00:00:00%2B07:00'
const MOOD = { mood: 4, loggedAt: '2026-12-01T09:00:00+07:00' }
const NIGHT = {
  bedAt: '2026-11-30T23:00:00+07:00',
  wokeAt: '2026-12-01T06:30:00+07:00',
  quality: 3,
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

async function signUp(email: string) {
  const body = { name: 'Test', email, password: 'test-password-123' }
  const response = await authPost(request('/auth/sign-up/email', undefined, 'POST', body))
  const token = response.headers.get('set-auth-token')
  if (!token) throw new Error('no bearer token')
  return token
}

const params = (id: string) => ({ params: Promise.resolve({ id }) })

const cases = [
  {
    name: 'moods',
    body: MOOD,
    change: { ...MOOD, mood: 2 },
    list: moods,
    add: addMood,
    edit: editMood,
    remove: removeMood,
  },
  {
    name: 'sleeps',
    body: NIGHT,
    change: { ...NIGHT, quality: 5 },
    list: sleeps,
    add: addSleep,
    edit: editSleep,
    remove: removeSleep,
  },
]

describe.each(cases)('$name', ({ name, body, change, list, add, edit, remove }) => {
  const listed = async (token: string) => {
    const response = await list(request(`/${name}?${RANGE}`, token), undefined)
    return ((await response.json()) as { items: unknown[] }).items
  }

  test('need a signed-in user', async () => {
    const response = await list(request(`/${name}?${RANGE}`), undefined)
    expect(response.status).toBe(401)
  })

  test('are private to their owner, who can change and remove them', async () => {
    const created = await add(request(`/${name}`, alice, 'POST', body), undefined)
    expect(created.status).toBe(201)
    const { id } = (await created.json()) as { id: string }
    expect(await listed(alice)).toHaveLength(1)
    expect(await listed(bob)).toHaveLength(0)

    const path = `/${name}/${id}`
    const stolen = await edit(request(path, bob, 'PATCH', change), params(id))
    expect(stolen.status).toBe(404)
    const taken = await remove(request(path, bob, 'DELETE'), params(id))
    expect(taken.status).toBe(404)

    const changed = await edit(request(path, alice, 'PATCH', change), params(id))
    expect(changed.status).toBe(200)
    expect(await changed.json()).toMatchObject('mood' in change ? { mood: 2 } : { quality: 5 })
    const removed = await remove(request(path, alice, 'DELETE'), params(id))
    expect(removed.status).toBe(204)
    expect(await listed(alice)).toHaveLength(0)
  })
})

test('values that make no sense are refused', async () => {
  const mood = await addMood(request('/moods', alice, 'POST', { ...MOOD, mood: 6 }), undefined)
  expect(mood.status).toBe(400)
  // Waking at the moment of going to bed, and more than a day later.
  for (const wokeAt of [NIGHT.bedAt, '2026-12-02T23:30:00+07:00']) {
    const body = { ...NIGHT, wokeAt }
    const night = await addSleep(request('/sleeps', alice, 'POST', body), undefined)
    expect(night.status).toBe(400)
  }
})
