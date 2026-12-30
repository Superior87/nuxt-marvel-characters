const aiSearchIndicators = /\b(?:who|that|with|without|having|has|have|can|able\s+to|belongs?(?:\s+to)?|members?(?:\s+of)?|from|similar(?:\s+to)?|like|resembl(?:e|es|ing)|alignment|species|abilities|powers?|team\s+affiliations?|affiliated\s+with|superheroes?|heroes|not|no|except|excluding|exclude|compared|comparison|than|stronger|weaker|faster|slower|better|worse|taller|shorter|older|younger|most|least|rank(?:ed|ing)?)\b/i

export function shouldUseAiSearch(query: string) {
  const normalizedQuery = query.trim()

  if (!normalizedQuery) return false

  return aiSearchIndicators.test(normalizedQuery)
    || /[,;]/.test(normalizedQuery)
    || /\b(?:and|or)\b/i.test(normalizedQuery)
    || /\b(?:good|evil|neutral)\b/i.test(normalizedQuery)
}

export function createSearchRequestGuard() {
  let generation = 0
  let controller: AbortController | undefined

  return {
    start() {
      controller?.abort()
      controller = new AbortController()
      generation++

      return { generation, signal: controller.signal }
    },
    invalidate() {
      generation++
      controller?.abort()
      controller = undefined
    },
    isCurrent(requestGeneration: number) {
      return generation === requestGeneration
    }
  }
}