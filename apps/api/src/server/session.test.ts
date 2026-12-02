import { expect, test } from 'bun:test'
import { useTestDb } from '@nori/db/testing'
import { POST as authPost } from '../app/api/auth/[...all]/route'
import { GET as goal } from '../app/api/nutrition-goal/route'
import { resetAuth } from './auth'

const post = (path: string, body: unknown, token?: string) =>
  authPost(
    new Request(`http://localhost:4000/api/auth/${path}`, {
      method: 'POST',
      headers: {
        'content-type': 'application/json',
        ...(token && { authorization: `Bearer ${token}` }),
      },
      body: JSON.stringify(body),
    }),
  )

const read = (token: string) =>
  goal(
    new Request('http://localhost:4000/api/nutrition-goal', {
      headers: { authorization: `Bearer ${token}` },
    }),
    undefined,
  )

test('email sign-in gives a token that sign-out revokes', async () => {
  process.env.BETTER_AUTH_SECRET = 'test-only-secret-'.repeat(3)
  resetAuth()
  const close = await useTestDb()
  const credentials = { email: 'carol@example.test', password: 'test-password-123' }

  await post('sign-up/email', { name: 'Test', ...credentials })
  const wrong = await post('sign-in/email', { ...credentials, password: 'wrong-password' })
  expect(wrong.status).toBe(401)

  const signedIn = await post('sign-in/email', credentials)
  const token = signedIn.headers.get('set-auth-token') ?? ''
  // 404: signed in, no target set yet.
  expect((await read(token)).status).toBe(404)

  expect((await post('sign-out', {}, token)).status).toBe(200)
  expect((await read(token)).status).toBe(401)

  resetAuth()
  await close()
})
