export function parsePage(value: unknown) {
  const page = Number(value);
  return Number.isInteger(page) && page > 0 ? page : 1;
}

export function matchesSearchPhrase(character: ICharacter, phrase: string) {
  const searchPhraseLowerCase = phrase.toLowerCase();

  return Object.values(character).some((value) => {
    if (value instanceof Array) {
      return value.join(' ').toLowerCase().includes(searchPhraseLowerCase);
    } else if (typeof value === 'string') {
      return value.toLowerCase().includes(searchPhraseLowerCase);
    } else {
      return false;
    }
  });
}
