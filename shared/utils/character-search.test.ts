import { describe, expect, it } from 'vitest'
import { createSearchRequestGuard, shouldUseAiSearch } from './character-search.ts'

describe('shouldUseAiSearch', () => {
  it('keeps short and multiword character names on ordinary search', () => {
    expect(shouldUseAiSearch('Spider-Man')).toBe(false)
    expect(shouldUseAiSearch('Captain Marvel')).toBe(false)
    expect(shouldUseAiSearch('Human Torch')).toBe(false)
    expect(shouldUseAiSearch('Bruce Banner')).toBe(false)
  })

  it('routes conditions, multiple attributes, alignment, and similarity phrases to AI', () => {
    expect(shouldUseAiSearch('human superheroes who can fly')).toBe(true)
    expect(shouldUseAiSearch('Avengers members with flight')).toBe(true)
    expect(shouldUseAiSearch('human, flight, Avengers')).toBe(true)
    expect(shouldUseAiSearch('characters similar to Spider-Man')).toBe(true)
    expect(shouldUseAiSearch('heroes without flight')).toBe(true)
    expect(shouldUseAiSearch('stronger than Hulk')).toBe(true)
    expect(shouldUseAiSearch('Good')).toBe(true)
  })

  it('does not classify an empty search as AI', () => {
    expect(shouldUseAiSearch('  ')).toBe(false)
  })
})

describe('createSearchRequestGuard', () => {
  it('aborts and invalidates obsolete requests so only the newest generation is current', () => {
    const guard = createSearchRequestGuard()
    const first = guard.start()
    const second = guard.start()

    expect(first.signal.aborted).toBe(true)
    expect(guard.isCurrent(first.generation)).toBe(false)
    expect(guard.isCurrent(second.generation)).toBe(true)

    guard.invalidate()

    expect(second.signal.aborted).toBe(true)
    expect(guard.isCurrent(second.generation)).toBe(false)
  })
})