import type { ICharacter } from '#shared/types/character'
import type { CharacterFilters } from '#shared/types/character-filters'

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

export function matchesCharacterFilters(character: ICharacter, filters: CharacterFilters) {
  const predicates: Array<(character: ICharacter) => boolean> = []
  const addPredicate = (value: string | null | undefined, matcher: (character: ICharacter, value: string) => boolean) => {
    const normalizedValue = value?.trim()

    if (normalizedValue) {
      predicates.push((candidate) => matcher(candidate, normalizedValue))
    }
  }

  addPredicate(filters.name, (candidate, value) => candidate.name.toLowerCase().includes(value.toLowerCase()))
  addPredicate(filters.alterEgo, (candidate, value) => candidate.alterEgo.some((alterEgo) => alterEgo.toLowerCase().includes(value.toLowerCase())))
  addPredicate(filters.species, (candidate, value) => candidate.species.toLowerCase().includes(value.toLowerCase()))
  addPredicate(filters.alignment, (candidate, value) => matchesAlignment(candidate.alignment, value))
  filters.abilities.forEach((ability) => {
    addPredicate(ability, (candidate, value) => candidate.abilities.some((candidateAbility) => candidateAbility.toLowerCase().includes(value.toLowerCase())))
  })
  filters.teamAffiliations.forEach((team) => {
    addPredicate(team, (candidate, value) => candidate.teamAffiliations.some((candidateTeam) => candidateTeam.toLowerCase().includes(value.toLowerCase())))
  })

  if (predicates.length === 0) return false

  return filters.match === 'all'
    ? predicates.every((predicate) => predicate(character))
    : predicates.some((predicate) => predicate(character))
}

export function filterCharactersByFilters(characters: ICharacter[], filters: CharacterFilters) {
  return characters.filter((character) => matchesCharacterFilters(character, filters))
}

function matchesAlignment(alignment: string, value: string) {
  const normalizedAlignment = alignment.toLowerCase()
  const normalizedValue = value.toLowerCase()

  if (normalizedValue === 'good') return normalizedAlignment.endsWith(' good')
  if (normalizedValue === 'evil') return normalizedAlignment.endsWith(' evil')
  if (normalizedValue === 'neutral') return normalizedAlignment === 'neutral'

  return normalizedAlignment.includes(normalizedValue)
}
