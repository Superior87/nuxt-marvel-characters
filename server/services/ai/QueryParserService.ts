import { createGoogle } from '@ai-sdk/google'
import { generateText, Output } from 'ai'
import { z } from 'zod'

const MAX_RETURNED_CHARACTERS = 100

const filterSchema = z.object({
  name: z.string().min(1).max(100).nullable(),
  alterEgo: z.string().min(1).max(100).nullable(),
  species: z.string().min(1).max(100).nullable(),
  alignment: z.string().min(1).max(100).nullable(),
  abilities: z.array(z.string().min(1).max(100)).max(8),
  teamAffiliations: z.array(z.string().min(1).max(100)).max(8),
  match: z.enum(['all', 'any'])
}).strict()

export const characterInterpretationSchema = z.object({
  filters: filterSchema,
  unsupported: z.array(z.string().min(1).max(120)).max(8)
}).strict()

export const characterInterpretRequestSchema = z.object({
  query: z.string().max(200).trim().min(1)
}).strict()

export type ParsedCharacterQuery = z.infer<typeof characterInterpretationSchema>
export type QueryGenerator = (query: string) => Promise<unknown>

const parserSystemPrompt = `
Convert the user's request into filters for Marvel character records.

Use only these fields: name, alterEgo, species, alignment, abilities, and teamAffiliations. Use null for unspecified scalar fields, empty arrays for unspecified list fields, and match "all" unless the user clearly asks for alternatives (then use "any"). Extract only explicit criteria; do not invent character names, species, abilities, or affiliations. A request using "superhero" or "superheroes" may map to alignment "Good". Omit "super" prefix, e.g. instead of "superspeed" use just "speed".

Put conditions that cannot be represented by these fields in unsupported, including negation, similarity/comparison, rankings, and other constraints. Do not convert a similarity request into a name match. When a request includes any unsupported condition, preserve any clear supported filters but report every unsupported condition so the application can avoid showing an incomplete result. If no supported criteria are present, leave all filters empty.
`

export async function parseQuery(
  query: string,
  apiKey: string,
  generate: QueryGenerator = (prompt) => generateWithGoogle(prompt, apiKey)
): Promise<ParsedCharacterQuery> {
  const generated = await generate(query)
  return characterInterpretationSchema.parse(generated)
}

export async function buildCharacterInterpretation(
  parsed: ParsedCharacterQuery,
  loadCharacters: () => Promise<ICharacter[]>
) {
  const hasCriteria = hasUsableCriteria(parsed.filters)

  if (parsed.unsupported.length > 0 || !hasCriteria) {
    return { ...parsed, characters: [] as ICharacter[] }
  }

  const matchedCharacters = filterCharactersByFilters(await loadCharacters(), parsed.filters)

  if (matchedCharacters.length > MAX_RETURNED_CHARACTERS) {
    return {
      ...parsed,
      unsupported: [...parsed.unsupported, 'The search matched too many characters to return a complete result.'],
      characters: [] as ICharacter[]
    }
  }

  return { ...parsed, characters: matchedCharacters }
}

async function generateWithGoogle(query: string, apiKey: string) {
  const google = createGoogle({ apiKey })
  const { output } = await generateText({
    model: google('gemini-3.5-flash-lite'),
    output: Output.object({ schema: characterInterpretationSchema }),
    system: parserSystemPrompt,
    prompt: query,
    maxOutputTokens: 512
  })

  return output
}

function hasUsableCriteria(filters: ParsedCharacterQuery['filters']) {
  return Boolean(
    filters.name?.trim()
    || filters.alterEgo?.trim()
    || filters.species?.trim()
    || filters.alignment?.trim()
    || filters.abilities.some((ability) => ability.trim())
    || filters.teamAffiliations.some((team) => team.trim())
  )
}