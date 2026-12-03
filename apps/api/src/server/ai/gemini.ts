// Gemini generateContent, https://aistudio.google.com/docs/models
import { photoType } from '@nori/shared'

const DEFAULT_MODEL = 'gemini-3.5-flash-lite'
const BASE = 'https://generativelanguage.googleapis.com/v1beta/models'
// The app gives up after 15 seconds on text and 30 on a picture.
const TIMEOUT_MS = 12_000
const PHOTO_TIMEOUT_MS = 25_000

export const modelConfigured = () => Boolean(process.env.GEMINI_API_KEY)

/**
 * Sends only the instruction and the typed text or picture, nothing about the
 * account, and returns the parsed JSON answer. Errors carry no content, so
 * nothing the user sent reaches the log.
 */
export async function askModel(
  instruction: string,
  schema: object,
  input: string | { image: string },
): Promise<unknown> {
  const part =
    typeof input === 'string'
      ? { text: input }
      : { inlineData: { mimeType: photoType(input.image), data: input.image } }
  const model = process.env.GEMINI_MODEL || DEFAULT_MODEL
  const response = await fetch(`${BASE}/${model}:generateContent`, {
    method: 'POST',
    headers: {
      'content-type': 'application/json',
      'x-goog-api-key': process.env.GEMINI_API_KEY ?? '',
    },
    signal: AbortSignal.timeout(typeof input === 'string' ? TIMEOUT_MS : PHOTO_TIMEOUT_MS),
    body: JSON.stringify({
      systemInstruction: { parts: [{ text: instruction }] },
      contents: [{ role: 'user', parts: [part] }],
      generationConfig: { responseMimeType: 'application/json', responseJsonSchema: schema },
    }),
  })
  if (!response.ok) {
    console.error('model request failed:', response.status)
    throw new Error('model request failed')
  }
  const body = (await response.json()) as {
    candidates?: { content?: { parts?: { text?: string }[] } }[]
  }
  const answer = body.candidates?.[0]?.content?.parts?.map((part) => part.text ?? '').join('')
  return JSON.parse(answer || 'null')
}
