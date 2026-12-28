import { parseCharacterFilters } from '../../services/ai/queryParser'
import { characterQuerySchema } from '../../utils/characters'

export default defineEventHandler(async (event) => {
  const validatedQuery = characterQuerySchema.safeParse(getQuery(event))

  if (!validatedQuery.success) {
    throw createError({
      statusCode: 400,
      statusMessage: 'Invalid query',
      data: validatedQuery.error.issues
    })
  }

  const { q } = validatedQuery.data

  if (!q) {
    throw createError({
      statusCode: 400,
      statusMessage: 'Query is required'
    })
  }

  return parseCharacterFilters(event, q)
})
