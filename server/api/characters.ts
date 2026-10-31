import marvelCharacters from '~/assets/marvel_150_characters.json';

export type AlignmentType = 'Lawful Good' | 'Neutral Good' | 'Chaotic Good' | 'Lawful Neutral' | 'Neutral' | 'Chaotic Neutral' | 'Lawful Evil' | 'Neutral Evil' | 'Chaotic Evil';

export interface ICharacter {
  id: string;
  name: string;
  alterEgo: string[];
  species: string;
  teamAffiliations: string[];
  abilities: string[];
  alignment: AlignmentType;
  sourceUrl?: string;
}

export default defineEventHandler((/*event*/) => {
  return marvelCharacters;
})
