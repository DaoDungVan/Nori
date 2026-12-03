import { and, eq, getDb, mealLog, mealPhoto } from '@nori/db'
import { owned } from './meals'

const ownedPhoto = (userId: string, mealId: string) =>
  and(eq(mealPhoto.mealId, mealId), eq(mealPhoto.userId, userId))

/** False when the meal does not exist or belongs to someone else. */
export async function savePhoto(userId: string, mealId: string, image: string) {
  const meals = await getDb().select({ id: mealLog.id }).from(mealLog).where(owned(userId, mealId))
  if (meals.length === 0) return false
  await getDb()
    .insert(mealPhoto)
    .values({ mealId, userId, imageBase64: image })
    .onConflictDoUpdate({
      target: mealPhoto.mealId,
      set: { imageBase64: image, updatedAt: new Date() },
    })
  return true
}

/** Undefined when there is none, or it is someone else's. */
export async function readPhoto(userId: string, mealId: string) {
  const [row] = await getDb()
    .select({ image: mealPhoto.imageBase64 })
    .from(mealPhoto)
    .where(ownedPhoto(userId, mealId))
  return row?.image
}

export async function deletePhoto(userId: string, mealId: string) {
  const rows = await getDb().delete(mealPhoto).where(ownedPhoto(userId, mealId)).returning()
  return rows.length > 0
}
