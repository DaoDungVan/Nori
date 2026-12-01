import { describe, expect, test } from 'bun:test'
import { healthSchema } from '@nori/shared'
import { GET } from './route'

describe('GET /api/health', () => {
  test('returns a body matching the shared contract', async () => {
    const response = GET()

    expect(response.status).toBe(200)
    expect(healthSchema.parse(await response.json())).toEqual({ status: 'ok' })
  })
})
