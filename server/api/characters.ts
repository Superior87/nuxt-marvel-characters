import { characterQuerySchema, filterCharacters, parseFiltersParam } from '../utils/characters'

export default defineEventHandler(async (event) => {
  const validatedQuery = characterQuerySchema.safeParse(getQuery(event))

  if (!validatedQuery.success) {
    throw createError({
      statusCode: 400,
      statusMessage: 'Invalid query',
      data: validatedQuery.error.issues
    })
  }

  const { q, filters } = validatedQuery.data
  const parsedFilters = parseFiltersParam(filters)
  const supabase = createSupabaseClient(event)
  const { data, error } = await supabase
    .from('character')
    .select('id,name,alter_ego,species,team_affiliations,abilities,alignment,source_url')
    .order('name')

  if (error) {
    throw createError({
      statusCode: 502,
      statusMessage: 'Failed to load characters'
    })
  }

  const validatedResult = charactersSchema.safeParse((data ?? []).map(toCharacter))

  if (!validatedResult.success) {
    throw createError({
      statusCode: 500,
      statusMessage: 'Invalid character data'
    })
  }

  return filterCharacters(validatedResult.data, q, parsedFilters)
})
