import { pingDb } from '@nori/db'
import type { Health } from '@nori/shared'

export const dynamic = 'force-dynamic'

export async function GET() {
  try {
    await pingDb()
    const body: Health = { status: 'ok', database: 'connected' }
    return Response.json(body)
  } catch {
    // The driver message can contain connection details, so it is not returned.
    const body: Health = { status: 'error', database: 'unreachable' }
    return Response.json(body, { status: 503 })
  }
}
