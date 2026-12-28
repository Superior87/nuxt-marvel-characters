import { z } from 'zod'

export const characterFiltersSchema = z.object({
  name: z.string().nullable(),
  alterEgo: z.string().nullable(),
  species: z.string().nullable(),
  alignment: z.string().nullable(),
  abilities: z.array(z.string()),
  teamAffiliations: z.array(z.string()),
  match: z.enum(['all', 'any'])
})

export type ICharacterFilters = z.infer<typeof characterFiltersSchema>

export function emptyCharacterFilters(): ICharacterFilters {
  return {
    name: null,
    alterEgo: null,
    species: null,
    alignment: null,
    abilities: [],
    teamAffiliations: [],
    match: 'all'
  }
}

export function hasActiveCharacterFilters(filters: ICharacterFilters) {
  return Boolean(
    filters.name ||
    filters.alterEgo ||
    filters.species ||
    filters.alignment ||
    filters.abilities.length ||
    filters.teamAffiliations.length
  )
}
