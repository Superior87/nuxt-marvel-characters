import assert from 'node:assert/strict'
import { describe, it } from 'node:test'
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

    assert.equal(matchesCharacterFilters(character, filters), true)
    assert.deepEqual(filterCharactersByFilters([character, createCharacter({ id: 'other', abilities: ['Telepathy'] })], filters), [character])
  })

  it('requires every flattened criterion for all and any one criterion for any', () => {
    const character = createCharacter({ abilities: ['Telepathy'] })
    const filters = createFilters({ abilities: ['Flight', 'Telepathy'] })

    assert.equal(matchesCharacterFilters(character, filters), false)
    assert.equal(matchesCharacterFilters(character, { ...filters, match: 'any' }), true)
  })

  it('matches broad Good and Evil categories and treats standalone Neutral separately', () => {
    const alignments: ICharacter['alignment'][] = [
      'Lawful Good', 'Neutral Good', 'Chaotic Good',
      'Lawful Neutral', 'Neutral', 'Chaotic Neutral',
      'Lawful Evil', 'Neutral Evil', 'Chaotic Evil'
    ]
    const characters = alignments.map((alignment, index) => createCharacter({ id: String(index), alignment }))

    assert.deepEqual(filterCharactersByFilters(characters, createFilters({ alignment: 'Good' })).map(({ alignment }) => alignment), ['Lawful Good', 'Neutral Good', 'Chaotic Good'])
    assert.deepEqual(filterCharactersByFilters(characters, createFilters({ alignment: 'Evil' })).map(({ alignment }) => alignment), ['Lawful Evil', 'Neutral Evil', 'Chaotic Evil'])
    assert.deepEqual(filterCharactersByFilters(characters, createFilters({ alignment: 'Neutral' })).map(({ alignment }) => alignment), ['Neutral'])
    assert.deepEqual(filterCharactersByFilters(characters, createFilters({ alignment: 'Chaotic Good' })).map(({ alignment }) => alignment), ['Chaotic Good'])
  })

  it('does not match empty criteria or blank values', () => {
    const character = createCharacter()

    assert.equal(matchesCharacterFilters(character, createFilters()), false)
    assert.equal(matchesCharacterFilters(character, createFilters({ name: '  ', abilities: [''] })), false)
  })
})

describe('matchesSearchPhrase', () => {
  it('preserves ordinary substring searches across character fields and array entries', () => {
    const character = createCharacter()

    assert.equal(matchesSearchPhrase(character, 'captain mar'), true)
    assert.equal(matchesSearchPhrase(character, 'energy absor'), true)
    assert.equal(matchesSearchPhrase(character, 'not a character field'), false)
  })
})