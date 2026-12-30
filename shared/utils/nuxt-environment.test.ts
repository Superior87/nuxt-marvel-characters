import { describe, expect, it } from 'vitest'
import { useRuntimeConfig } from '#imports'

describe('Nuxt test environment', () => {
  it('initializes the Nuxt runtime config composable', () => {
    expect(useRuntimeConfig()).toBeDefined()
  })
})