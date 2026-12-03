import { z } from 'zod'

/** About 2 MB of picture. The app shrinks it to far less before sending. */
export const PHOTO_MAX_LENGTH = 2_800_000

/** The first characters of a JPEG, PNG or WebP file written as base64. */
export const photoType = (base64: string) =>
  base64.startsWith('/9j/')
    ? 'image/jpeg'
    : base64.startsWith('iVBORw0KGgo')
      ? 'image/png'
      : base64.startsWith('UklGR')
        ? 'image/webp'
        : undefined

export const photoSchema = z
  .base64()
  .max(PHOTO_MAX_LENGTH)
  .refine((value) => photoType(value) !== undefined, 'Not a picture')

/** The picture of one meal, as sent and as returned. */
export const mealPhotoSchema = z.strictObject({ image: photoSchema })
