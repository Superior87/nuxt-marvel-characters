import type { ICharacter } from '#shared/types/character'
import type { ICharacterFilters } from '#shared/types/character-filters'

function includesTerm(value: string, term: string) {
  return value.toLowerCase().includes(term.toLowerCase())
}

function matchesAnyTerm(values: string[], terms: string[]) {
  return terms.some((term) => values.some((value) => includesTerm(value, term)))
}

export function matchesSearchPhrase(character: ICharacter, phrase: string) {
  const searchPhraseLowerCase = phrase.toLowerCase()

  return Object.values(character).some((value) => {
    if (value instanceof Array) {
      return value.join(' ').toLowerCase().includes(searchPhraseLowerCase)
    } else if (typeof value === 'string') {
      return value.toLowerCase().includes(searchPhraseLowerCase)
    } else {
      return false
    }
  })
}

export function matchesCharacterFilters(character: ICharacter, filters: ICharacterFilters) {
  const checks: boolean[] = []

  if (filters.name) checks.push(includesTerm(character.name, filters.name))
  if (filters.alterEgo) checks.push(matchesAnyTerm(character.alterEgo, [filters.alterEgo]))
  if (filters.species) checks.push(includesTerm(character.species, filters.species))
  if (filters.alignment) checks.push(includesTerm(character.alignment, filters.alignment))
  if (filters.abilities.length) checks.push(matchesAnyTerm(character.abilities, filters.abilities))
  if (filters.teamAffiliations.length) checks.push(matchesAnyTerm(character.teamAffiliations, filters.teamAffiliations))

  if (checks.length === 0) return true

  return filters.match === 'any' ? checks.some(Boolean) : checks.every(Boolean)
}
