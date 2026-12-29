import assert from 'node:assert/strict'
import { describe, it } from 'node:test'
import { createSearchRequestGuard, shouldUseAiSearch } from './character-search.ts'

describe('shouldUseAiSearch', () => {
  it('keeps short and multiword character names on ordinary search', () => {
    assert.equal(shouldUseAiSearch('Spider-Man'), false)
    assert.equal(shouldUseAiSearch('Captain Marvel'), false)
    assert.equal(shouldUseAiSearch('Human Torch'), false)
    assert.equal(shouldUseAiSearch('Bruce Banner'), false)
  })

  it('routes conditions, multiple attributes, alignment, and similarity phrases to AI', () => {
    assert.equal(shouldUseAiSearch('human superheroes who can fly'), true)
    assert.equal(shouldUseAiSearch('Avengers members with flight'), true)
    assert.equal(shouldUseAiSearch('human, flight, Avengers'), true)
    assert.equal(shouldUseAiSearch('characters similar to Spider-Man'), true)
    assert.equal(shouldUseAiSearch('heroes without flight'), true)
    assert.equal(shouldUseAiSearch('stronger than Hulk'), true)
    assert.equal(shouldUseAiSearch('Good'), true)
  })

  it('does not classify an empty search as AI', () => {
    assert.equal(shouldUseAiSearch('  '), false)
  })
})

describe('createSearchRequestGuard', () => {
  it('aborts and invalidates obsolete requests so only the newest generation is current', () => {
    const guard = createSearchRequestGuard()
    const first = guard.start()
    const second = guard.start()

    assert.equal(first.signal.aborted, true)
    assert.equal(guard.isCurrent(first.generation), false)
    assert.equal(guard.isCurrent(second.generation), true)

    guard.invalidate()

    assert.equal(second.signal.aborted, true)
    assert.equal(guard.isCurrent(second.generation), false)
  })
})