import {
  buildCharacterInterpretation,
  characterInterpretRequestSchema,
  parseQuery
} from '../../services/ai/QueryParserService'
import { loadCharacters } from '../../utils/characters'

export default defineEventHandler(async (event) => {
  const request = characterInterpretRequestSchema.safeParse(await readBody(event))

  if (!request.success) {
    throw createError({
      statusCode: 400,
      statusMessage: 'Invalid character search request'
    })
  }

  const { geminiApiKey } = useRuntimeConfig(event)

  if (typeof geminiApiKey !== 'string' || !geminiApiKey.trim()) {
    throw createError({
      statusCode: 503,
      statusMessage: 'AI search is not configured'
    })
  }

  let parsed

  try {
    parsed = await parseQuery(request.data.query, geminiApiKey)
  } catch {
    throw createError({
      statusCode: 502,
      statusMessage: 'Unable to interpret this search. Please try again.'
    })
  }

  return buildCharacterInterpretation(parsed, () => loadCharacters(event))
})