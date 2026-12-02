import { afterAll, beforeAll, describe, expect, test } from 'bun:test'
import { proxy } from './proxy'

const WEB = 'http://localhost:5000'
const previous = process.env.WEB_ORIGINS

beforeAll(() => {
  process.env.WEB_ORIGINS = WEB
})

afterAll(() => {
  if (previous === undefined) delete process.env.WEB_ORIGINS
  else process.env.WEB_ORIGINS = previous
})

const call = (method: string, origin?: string) =>
  proxy(
    new Request('http://localhost:4000/api/meals', {
      method,
      headers: origin ? { origin } : {},
    }),
  )

describe('CORS', () => {
  test('answers the preflight of a listed origin', () => {
    const response = call('OPTIONS', WEB)

    expect(response.status).toBe(204)
    expect(response.headers.get('access-control-allow-origin')).toBe(WEB)
    expect(response.headers.get('access-control-allow-headers')).toContain('authorization')
  })

  test('lets a listed origin read the sign-in token', () => {
    const response = call('POST', WEB)

    expect(response.headers.get('access-control-expose-headers')).toBe('set-auth-token')
    expect(response.headers.get('access-control-allow-credentials')).toBeNull()
  })

  test('gives other origins and non-browsers nothing', () => {
    for (const response of [call('OPTIONS', 'https://evil.example'), call('GET')]) {
      expect(response.headers.get('access-control-allow-origin')).toBeNull()
    }
  })
})
