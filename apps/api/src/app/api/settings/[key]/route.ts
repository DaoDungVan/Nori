import { isSettingKey, settingSchemas } from '@nori/shared'
import { deleteSetting, saveSetting } from '../../../../server/account/settings'
import { authed, notFound, readJson } from '../../../../server/http'

type Context = { params: Promise<{ key: string }> }

const done = () => new Response(null, { status: 204 })

export const PUT = authed<Context>(async (request, userId, { params }) => {
  const { key } = await params
  if (!isSettingKey(key)) return notFound()
  await saveSetting(userId, key, await readJson(request, settingSchemas[key]))
  return done()
})

export const DELETE = authed<Context>(async (_request, userId, { params }) => {
  const { key } = await params
  if (!isSettingKey(key)) return notFound()
  await deleteSetting(userId, key)
  return done()
})
