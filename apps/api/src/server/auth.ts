import { drizzleAdapter } from '@better-auth/drizzle-adapter'
import { account, getDb, session, user, verification } from '@nori/db'
import { betterAuth } from 'better-auth'
import { bearer } from 'better-auth/plugins'
import { webOrigins } from './web-origins'

function createAuth() {
  const secret = process.env.BETTER_AUTH_SECRET
  if (!secret || secret.length < 32) {
    throw new Error('BETTER_AUTH_SECRET must have at least 32 characters')
  }
  const googleClientId = process.env.GOOGLE_CLIENT_ID
  const googleClientSecret = process.env.GOOGLE_CLIENT_SECRET

  return betterAuth({
    appName: 'Nori',
    secret,
    baseURL: process.env.BETTER_AUTH_URL ?? 'http://localhost:4000',
    trustedOrigins: webOrigins(),
    database: drizzleAdapter(getDb(), {
      provider: 'pg',
      schema: { user, session, account, verification },
    }),
    emailAndPassword: { enabled: true, minPasswordLength: 8 },
    // Google sign-in is on only once an OAuth client has been configured.
    socialProviders:
      googleClientId && googleClientSecret
        ? {
            google: {
              // The web client first; the iPhone client may follow after a comma,
              // since a token can be issued to either.
              clientId: googleClientId.split(',').map((id) => id.trim()),
              clientSecret: googleClientSecret,
            },
          }
        : {},
    // The mobile app sends `Authorization: Bearer <token>` instead of cookies.
    plugins: [bearer()],
    advanced: { database: { generateId: 'uuid' } },
    telemetry: { enabled: false },
  })
}

let instance: ReturnType<typeof createAuth> | undefined

/** Created on first use so that builds need neither a database nor secrets. */
export function getAuth() {
  instance ??= createAuth()
  return instance
}

/** For tests only: the next call builds a new instance. */
export function resetAuth() {
  instance = undefined
}
