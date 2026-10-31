<script setup lang="ts">

import type { ICharacter } from "#server/api/characters";
import CharacterCard from "./CharacterCard.vue";

const { data: marvelCharacters, status } = await useFetch('/api/characters');
console.log('status', status);

const searchPhrase = ref('');

const searchPhraseLowerCase = computed(() => searchPhrase.value.toLowerCase());

const charactersList = computed(() => {
  return (marvelCharacters.value as ICharacter[]).filter(containsSearchPhrase);
});

function containsSearchPhrase(character: ICharacter) {
  return Object.values(character).some((val) => {
    if (val instanceof Array) {
      return val.join(' ').toLowerCase().includes(searchPhraseLowerCase.value);
    } else if (typeof val === 'string') {
      return val.toLowerCase().includes(searchPhraseLowerCase.value);
    } else {
      return false;
    }
  });
}
</script>

<template>
  <div>
    Found {{ charactersList.length }} characters
  </div>
  <div>
    <v-text-field v-model="searchPhrase"/>
    <v-row class="mt-5">
      <v-col
        v-for="(character) in charactersList"
        :key="character.id"
        cols="6"
        lg="4"
      >
        <CharacterCard :character="character"/>
      </v-col>
    </v-row>

  </div>
</template>

