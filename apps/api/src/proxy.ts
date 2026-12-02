import { NextResponse } from 'next/server'
import { webOrigins } from './server/web-origins'

export const config = { matcher: '/api/:path*' }

/**
 * Lets the listed web addresses call the API from a browser. Other origins get
 * no CORS headers, so the browser blocks them. Cookies are never allowed: the
 * app signs in with a bearer token.
 */
export function proxy(request: Request) {
  const origin = request.headers.get('origin')
  const allowed = origin !== null && webOrigins().includes(origin)
  const preflight = request.method === 'OPTIONS'
  const response = preflight ? new NextResponse(null, { status: 204 }) : NextResponse.next()

  response.headers.append('vary', 'origin')
  if (!allowed) return response

  response.headers.set('access-control-allow-origin', origin)
  // Sign-in returns the token in this header.
  response.headers.set('access-control-expose-headers', 'set-auth-token')
  if (preflight) {
    response.headers.set('access-control-allow-methods', 'GET, POST, PUT, PATCH, DELETE')
    response.headers.set('access-control-allow-headers', 'authorization, content-type')
    response.headers.set('access-control-max-age', '600')
  }
  return response
}
