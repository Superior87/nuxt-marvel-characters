import assert from 'node:assert/strict'
import { describe, it } from 'node:test'
import {
  buildCharacterInterpretation,
  characterInterpretRequestSchema,
  characterInterpretationSchema,
  parseQuery
} from './QueryParserService.ts'

const filters = {
  name: null,
  alterEgo: null,
  species: 'Human',
  alignment: 'Good',
  abilities: ['Flight'],
  teamAffiliations: ['Avengers'],
  match: 'all' as const
}

const parsedQuery = {
  filters,
  unsupported: []
}

function createCharacter(overrides: Partial<ICharacter> = {}): ICharacter {
  return {
    id: 'hero-1',
    name: 'Captain Marvel',
    alterEgo: ['Carol Danvers'],
    species: 'Human-Kree hybrid',
    teamAffiliations: ['Avengers'],
    abilities: ['Flight'],
    alignment: 'Lawful Good',
    ...overrides
  }
}

describe('character interpretation request validation', () => {
  it('trims nonempty queries within the 200-character limit', () => {
    assert.deepEqual(characterInterpretRequestSchema.parse({ query: '  human heroes  ' }), { query: 'human heroes' })
    assert.equal(characterInterpretRequestSchema.safeParse({ query: ' '.repeat(201) }).success, false)
    assert.equal(characterInterpretRequestSchema.safeParse({ query: '' }).success, false)
    assert.equal(characterInterpretRequestSchema.safeParse({ query: 'valid', extra: true }).success, false)
  })

  it('bounds parser output and rejects invalid structures', () => {
    assert.deepEqual(characterInterpretationSchema.parse(parsedQuery), parsedQuery)
    assert.equal(characterInterpretationSchema.safeParse({ ...parsedQuery, unexpected: true }).success, false)
    assert.equal(characterInterpretationSchema.safeParse({ filters: { ...filters, abilities: Array(9).fill('Flight') }, unsupported: [] }).success, false)
  })
})

describe('parseQuery', () => {
  it('validates structured provider output without requiring live credentials', async () => {
    let receivedQuery = ''
    const result = await parseQuery('Show human heroes who can fly', 'test-key', async (query) => {
      receivedQuery = query
      return parsedQuery
    })

    assert.equal(receivedQuery, 'Show human heroes who can fly')
    assert.deepEqual(result, parsedQuery)
  })

  it('propagates provider failures for safe handling at the endpoint boundary', async () => {
    await assert.rejects(parseQuery('human heroes', 'test-key', async () => {
      throw new Error('provider detail')
    }), /provider detail/)
  })
})

describe('buildCharacterInterpretation', () => {
  it('uses the mocked character loader and returns only matching validated records', async () => {
    let loadCount = 0
    const result = await buildCharacterInterpretation(parsedQuery, async () => {
      loadCount++
      return [createCharacter(), createCharacter({ id: 'hero-2', abilities: ['Telepathy'] })]
    })

    assert.equal(loadCount, 1)
    assert.deepEqual(result.characters.map(({ id }) => id), ['hero-1'])
  })

  it('does not load or present partial results for unsupported or empty filters', async () => {
    let loadCount = 0
    const loadCharacters = async () => {
      loadCount++
      return [createCharacter()]
    }

    const unsupported = await buildCharacterInterpretation({ ...parsedQuery, unsupported: ['similarity'] }, loadCharacters)
    const empty = await buildCharacterInterpretation({
      filters: { name: null, alterEgo: null, species: null, alignment: null, abilities: [], teamAffiliations: [], match: 'all' },
      unsupported: []
    }, loadCharacters)

    assert.deepEqual(unsupported.characters, [])
    assert.deepEqual(empty.characters, [])
    assert.equal(loadCount, 0)
  })

  it('propagates character database failures without exposing partial results', async () => {
    await assert.rejects(buildCharacterInterpretation(parsedQuery, async () => {
      throw new Error('database detail')
    }), /database detail/)
  })
})