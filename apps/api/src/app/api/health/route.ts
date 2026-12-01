import type { Health } from '@nori/shared'

export function GET() {
  const body: Health = { status: 'ok' }
  return Response.json(body)
}
