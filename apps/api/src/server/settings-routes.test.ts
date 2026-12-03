import { afterAll, beforeAll, describe, expect, test } from 'bun:test'
import { useTestDb } from '@nori/db/testing'
import { POST as authPost } from '../app/api/auth/[...all]/route'
import { DELETE, PUT } from '../app/api/settings/[key]/route'
import { GET } from '../app/api/settings/route'
import { resetAuth } from './auth'

const BASE = 'http://localhost:4000/api'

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

const at = (key: string) => ({ params: Promise.resolve({ key }) })
const put = (token: string | undefined, key: string, body: unknown) =>
  PUT(request(`settings/${key}`, token, 'PUT', body), at(key))
const all = async (token: string) =>
  (await (await GET(request('settings', token), {})).json()).items

beforeAll(async () => {
  process.env.BETTER_AUTH_SECRET = 'test-only-secret-'.repeat(3)
  resetAuth()
  close = await useTestDb()
  owner = await signUp('owner@example.test')
  other = await signUp('other@example.test')
})

afterAll(async () => {
  resetAuth()
  await close()
})

describe('account settings', () => {
  test('are kept, replaced and removed per account', async () => {
    expect((await put(owner, 'favourites', { ids: [1, 2] })).status).toBe(204)
    expect((await put(owner, 'favourites', { ids: [3] })).status).toBe(204)
    expect((await put(owner, 'theme', { mode: 'dark' })).status).toBe(204)
    expect(await all(owner)).toEqual({ favourites: { ids: [3] }, theme: { mode: 'dark' } })
    expect(await all(other)).toEqual({})

    await put(other, 'favourites', { ids: [9] })
    await DELETE(request('settings/theme', owner, 'DELETE'), at('theme'))
    expect(await all(owner)).toEqual({ favourites: { ids: [3] } })
    expect(await all(other)).toEqual({ favourites: { ids: [9] } })
  })

  test('refuse strangers, unknown kinds and wrong shapes', async () => {
    expect((await GET(request('settings'), {})).status).toBe(401)
    expect((await put(undefined, 'theme', { mode: 'dark' })).status).toBe(401)
    expect((await put(owner, 'password', { value: 'x' })).status).toBe(404)
    expect((await put(owner, 'constructor', {})).status).toBe(404)
    expect((await put(owner, 'theme', { mode: 'blue' })).status).toBe(400)
    expect((await put(owner, 'avatar', { image: 'aGVsbG8=' })).status).toBe(400)
  })
})
