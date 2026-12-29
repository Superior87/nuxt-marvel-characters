import { generateText, Output } from 'ai'
import { createGoogle } from '@ai-sdk/google'
import type { H3Event } from 'h3'
import { characterFiltersSchema, type ICharacterFilters } from '#shared/types/character-filters'
import { createSupabaseClient } from '../../utils/supabase'

const MODEL_ID = 'gemini-3.5-flash-lite'

interface CharacterVocabulary {
  species: string[]
  teamAffiliations: string[]
}

async function fetchVocabulary(event: H3Event): Promise<CharacterVocabulary> {
  try {
    const supabase = createSupabaseClient(event)
    const { data, error } = await supabase
      .from('character')
      .select('species,team_affiliations')

    if (error || !data) return { species: [], teamAffiliations: [] }

    const species = new Set<string>()
    const teamAffiliations = new Set<string>()

    for (const row of data as { species: string | null; team_affiliations: string[] | null }[]) {
      if (row.species) species.add(row.species)
      for (const team of row.team_affiliations ?? []) teamAffiliations.add(team)
    }

    return {
      species: [...species].sort(),
      teamAffiliations: [...teamAffiliations].sort()
    }
  } catch {
    return { species: [], teamAffiliations: [] }
  }
}

export async function parseCharacterFilters(event: H3Event, query: string): Promise<ICharacterFilters> {
  const { googleGenerativeAiApiKey } = useRuntimeConfig(event)

  if (!googleGenerativeAiApiKey) {
    throw createError({
      statusCode: 503,
      statusMessage: 'AI query parsing is not configured'
    })
  }

  const google = createGoogle({ apiKey: googleGenerativeAiApiKey })
  const vocabulary = await fetchVocabulary(event)

  const vocabularyLines = [
    vocabulary.species.length ? `Known species values: ${vocabulary.species.join(', ')}.` : '',
    vocabulary.teamAffiliations.length ? `Known team affiliations: ${vocabulary.teamAffiliations.join(', ')}.` : ''
  ].filter(Boolean)

  const { output } = await generateText({
    model: google(MODEL_ID),
    output: Output.object({ schema: characterFiltersSchema }),
    system: `
      Convert a user's natural language query into structured filters for a database of Marvel characters.

      Rules:
      - Do not invent values. Use null for unspecified scalar fields and empty arrays for unspecified abilities/teamAffiliations.
      - name: the character's name if the query mentions a specific character. 
      - alterEgo: a hero's civilian identity if mentioned.
      - species: use values from the known species list when possible; otherwise a short lowercase keyword (e.g. "human", "alien").
      - alignment: return a short substring that appears in the alignment value, e.g. "Good", "Evil", "Neutral", or a full value like "Lawful Good". "Good" matches Lawful/Neutral/Chaotic Good.
      - abilities: short keywords that literally appear in ability descriptions, e.g. "Flight", "strength", "web-slinging", "telepathy". Omit "super" prefix, e.g. instead of "superspeed" use just "speed". Do not invent ability names.
      - teamAffiliations: use values from the known team affiliations list when possible.
      - match: "all" when the query requires every condition (the default); "any" only when the query explicitly asks for alternatives (e.g. "or", "either").
      ${vocabularyLines.join('\n')}
    `,
    prompt: query
  })

  return output
}
