export function parsePage(value: unknown) {
  const page = Number(value);
  return Number.isInteger(page) && page > 0 ? page : 1;
}

const aiQueryKeywords = /\b(who|which|what|whom|whose|can|could|is|are|was|were|has|have|had|with|without|and|or|that|like|similar|good|evil|hero|heroes|heroine|villain|villains|able|shown|find|list|display|character|characters|superhero|superheroes)\b/i;

export function isAiSearchQuery(query: string) {
  const trimmed = query.trim();
  if (trimmed.length < 10) return false;
  return aiQueryKeywords.test(trimmed) || trimmed.split(/\s+/).length >= 5;
}
