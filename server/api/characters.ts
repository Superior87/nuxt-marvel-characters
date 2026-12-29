import { characterQuerySchema, filterCharacters, loadCharacters } from '../utils/characters'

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
  return filterCharacters(await loadCharacters(event), q)
})
