import { describe, expect, it } from 'vitest'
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
    expect(characterInterpretRequestSchema.parse({ query: '  human heroes  ' })).toEqual({ query: 'human heroes' })
    expect(characterInterpretRequestSchema.safeParse({ query: ' '.repeat(201) }).success).toBe(false)
    expect(characterInterpretRequestSchema.safeParse({ query: '' }).success).toBe(false)
    expect(characterInterpretRequestSchema.safeParse({ query: 'valid', extra: true }).success).toBe(false)
  })

  it('bounds parser output and rejects invalid structures', () => {
    expect(characterInterpretationSchema.parse(parsedQuery)).toEqual(parsedQuery)
    expect(characterInterpretationSchema.safeParse({ ...parsedQuery, unexpected: true }).success).toBe(false)
    expect(characterInterpretationSchema.safeParse({ filters: { ...filters, abilities: Array(9).fill('Flight') }, unsupported: [] }).success).toBe(false)
  })
})

describe('parseQuery', () => {
  it('validates structured provider output without requiring live credentials', async () => {
    let receivedQuery = ''
    const result = await parseQuery('Show human heroes who can fly', 'test-key', async (query) => {
      receivedQuery = query
      return parsedQuery
    })

    expect(receivedQuery).toBe('Show human heroes who can fly')
    expect(result).toEqual(parsedQuery)
  })

  it('propagates provider failures for safe handling at the endpoint boundary', async () => {
    await expect(parseQuery('human heroes', 'test-key', async () => {
      throw new Error('provider detail')
    })).rejects.toThrow('provider detail')
  })
})

describe('buildCharacterInterpretation', () => {
  it('uses the mocked character loader and returns only matching validated records', async () => {
    let loadCount = 0
    const result = await buildCharacterInterpretation(parsedQuery, async () => {
      loadCount++
      return [createCharacter(), createCharacter({ id: 'hero-2', abilities: ['Telepathy'] })]
    })

    expect(loadCount).toBe(1)
    expect(result.characters.map(({ id }) => id)).toEqual(['hero-1'])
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

    expect(unsupported.characters).toEqual([])
    expect(empty.characters).toEqual([])
    expect(loadCount).toBe(0)
  })

  it('propagates character database failures without exposing partial results', async () => {
    await expect(buildCharacterInterpretation(parsedQuery, async () => {
      throw new Error('database detail')
    })).rejects.toThrow('database detail')
  })
})