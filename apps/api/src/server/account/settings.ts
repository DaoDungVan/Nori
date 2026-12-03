import { and, eq, getDb, userSetting } from '@nori/db'
import { isSettingKey, type SettingKey, settingSchemas } from '@nori/shared'

const owned = (userId: string, key: SettingKey) =>
  and(eq(userSetting.userId, userId), eq(userSetting.key, key))

/** Everything kept for the account. A row that no longer fits is left out. */
export async function readSettings(userId: string) {
  const rows = await getDb().select().from(userSetting).where(eq(userSetting.userId, userId))
  const items: Record<string, unknown> = {}
  for (const { key, value } of rows) {
    if (!isSettingKey(key)) continue
    const parsed = settingSchemas[key].safeParse(JSON.parse(value))
    if (parsed.success) items[key] = parsed.data
  }
  return items
}

export async function saveSetting(userId: string, key: SettingKey, value: unknown) {
  const text = JSON.stringify(value)
  await getDb()
    .insert(userSetting)
    .values({ userId, key, value: text })
    .onConflictDoUpdate({
      target: [userSetting.userId, userSetting.key],
      set: { value: text, updatedAt: new Date() },
    })
}

export async function deleteSetting(userId: string, key: SettingKey) {
  await getDb().delete(userSetting).where(owned(userId, key))
}
