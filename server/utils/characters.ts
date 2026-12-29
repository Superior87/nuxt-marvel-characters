import { z } from 'zod'
import type { AlignmentType, ICharacter } from '#shared/types/character'
import { characterFiltersSchema, hasActiveCharacterFilters, type ICharacterFilters } from '#shared/types/character-filters'
import { matchesCharacterFilters, matchesSearchPhrase } from '#shared/utils/characters'

const alignmentValues = [
  'Lawful Good',
  'Neutral Good',
  'Chaotic Good',
  'Lawful Neutral',
  'Neutral',
  'Chaotic Neutral',
  'Lawful Evil',
  'Neutral Evil',
  'Chaotic Evil'
] as const satisfies readonly AlignmentType[]

export const characterQuerySchema = z.object({
  q: z.string().trim().max(200).optional().default(''),
  filters: z.string().optional()
})

export const characterSchema: z.ZodType<ICharacter> = z.object({
  id: z.string().min(1),
  name: z.string(),
  alterEgo: z.array(z.string()),
  species: z.string(),
  teamAffiliations: z.array(z.string()),
  abilities: z.array(z.string()),
  alignment: z.enum(alignmentValues),
  sourceUrl: z.string().optional()
})

export const charactersSchema = z.array(characterSchema)

interface CharacterRow {
  id: string
  name: string
  alter_ego: string[] | null
  species: string
  team_affiliations: string[] | null
  abilities: string[] | null
  alignment: AlignmentType
  source_url?: string | null
}

export function toCharacter(row: CharacterRow): ICharacter {
  return {
    id: row.id,
    name: row.name,
    alterEgo: row.alter_ego ?? [],
    species: row.species,
    teamAffiliations: row.team_affiliations ?? [],
    abilities: row.abilities ?? [],
    alignment: row.alignment,
    sourceUrl: row.source_url ?? undefined
  }
}

export function parseFiltersParam(raw: string | undefined): ICharacterFilters | undefined {
  if (!raw) return undefined

  try {
    const parsed = characterFiltersSchema.safeParse(JSON.parse(raw))
    return parsed.success ? parsed.data : undefined
  } catch {
    return undefined
  }
}

export function filterCharacters(characters: ICharacter[], query: string, filters?: ICharacterFilters) {
  if (filters && hasActiveCharacterFilters(filters)) {
    return characters.filter((character) => matchesCharacterFilters(character, filters))
  }

  if (!query) return characters

  return characters.filter((character) => matchesSearchPhrase(character, query))
}
