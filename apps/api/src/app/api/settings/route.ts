import { readSettings } from '../../../server/account/settings'
import { authed } from '../../../server/http'

export const GET = authed(async (_request, userId) =>
  Response.json({ items: await readSettings(userId) }),
)
