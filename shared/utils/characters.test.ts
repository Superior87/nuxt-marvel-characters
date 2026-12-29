import { describe, expect, it } from 'vitest'
import type { ICharacter } from '#shared/types/character'
import type { CharacterFilters } from '#shared/types/character-filters'
import { filterCharactersByFilters, matchesCharacterFilters, matchesSearchPhrase } from './characters.ts'

function createCharacter(overrides: Partial<ICharacter> = {}): ICharacter {
  return {
    id: 'hero-1',
    name: 'Captain Marvel',
    alterEgo: ['Carol Danvers'],
    species: 'Human-Kree hybrid',
    teamAffiliations: ['Avengers'],
    abilities: ['Flight', 'Energy Absorption'],
    alignment: 'Lawful Good',
    ...overrides
  }
}

function createFilters(overrides: Partial<CharacterFilters> = {}): CharacterFilters {
  return {
    name: null,
    alterEgo: null,
    species: null,
    alignment: null,
    abilities: [],
    teamAffiliations: [],
    match: 'all',
    ...overrides
  }
}

describe('matchesCharacterFilters', () => {
  it('matches contained text case-insensitively across scalar and array fields', () => {
    const character = createCharacter()
    const filters = createFilters({
      species: 'human',
      alignment: 'Good',
      abilities: ['flight'],
      teamAffiliations: ['avengers']
    })

    expect(matchesCharacterFilters(character, filters)).toBe(true)
    expect(filterCharactersByFilters([character, createCharacter({ id: 'other', abilities: ['Telepathy'] })], filters)).toEqual([character])
  })

  it('requires every flattened criterion for all and any one criterion for any', () => {
    const character = createCharacter({ abilities: ['Telepathy'] })
    const filters = createFilters({ abilities: ['Flight', 'Telepathy'] })

    expect(matchesCharacterFilters(character, filters)).toBe(false)
    expect(matchesCharacterFilters(character, { ...filters, match: 'any' })).toBe(true)
  })

  it('matches broad Good and Evil categories and treats standalone Neutral separately', () => {
    const alignments: ICharacter['alignment'][] = [
      'Lawful Good', 'Neutral Good', 'Chaotic Good',
      'Lawful Neutral', 'Neutral', 'Chaotic Neutral',
      'Lawful Evil', 'Neutral Evil', 'Chaotic Evil'
    ]
    const characters = alignments.map((alignment, index) => createCharacter({ id: String(index), alignment }))

    expect(filterCharactersByFilters(characters, createFilters({ alignment: 'Good' })).map(({ alignment }) => alignment)).toEqual(['Lawful Good', 'Neutral Good', 'Chaotic Good'])
    expect(filterCharactersByFilters(characters, createFilters({ alignment: 'Evil' })).map(({ alignment }) => alignment)).toEqual(['Lawful Evil', 'Neutral Evil', 'Chaotic Evil'])
    expect(filterCharactersByFilters(characters, createFilters({ alignment: 'Neutral' })).map(({ alignment }) => alignment)).toEqual(['Neutral'])
    expect(filterCharactersByFilters(characters, createFilters({ alignment: 'Chaotic Good' })).map(({ alignment }) => alignment)).toEqual(['Chaotic Good'])
  })

  it('does not match empty criteria or blank values', () => {
    const character = createCharacter()

    expect(matchesCharacterFilters(character, createFilters())).toBe(false)
    expect(matchesCharacterFilters(character, createFilters({ name: '  ', abilities: [''] }))).toBe(false)
  })
})

describe('matchesSearchPhrase', () => {
  it('preserves ordinary substring searches across character fields and array entries', () => {
    const character = createCharacter()

    expect(matchesSearchPhrase(character, 'captain mar')).toBe(true)
    expect(matchesSearchPhrase(character, 'energy absor')).toBe(true)
    expect(matchesSearchPhrase(character, 'not a character field')).toBe(false)
  })
})