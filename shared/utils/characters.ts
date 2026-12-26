import type { ICharacter } from '#shared/types/character'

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
