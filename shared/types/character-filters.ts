export interface CharacterFilters {
  name: string | null
  alterEgo: string | null
  species: string | null
  alignment: string | null
  abilities: string[]
  teamAffiliations: string[]
  match: 'all' | 'any'
}