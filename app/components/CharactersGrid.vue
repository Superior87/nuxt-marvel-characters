<script setup lang="ts">

import type { ICharacter } from "#server/api/characters";
import { debounce } from "lodash";
import CharacterCard from "./CharacterCard.vue";

const { data: marvelCharacters } = await useFetch('/api/characters');

const searchPhrase = ref('');
const debouncedSearchPhrase = ref('');

const updateDebouncedSearchPhrase = debounce((value: string) => {
  debouncedSearchPhrase.value = value;
}, 200);

watch(searchPhrase, updateDebouncedSearchPhrase);

const searchPhraseLowerCase = computed(() => debouncedSearchPhrase.value.toLowerCase());

const charactersList = computed(() => {
  return (marvelCharacters.value as ICharacter[])
    .filter(containsSearchPhrase)
    .sort((a, b) => a.name.localeCompare(b.name));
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
    <v-text-field
      v-model="searchPhrase"
      clearable
      prepend-inner-icon="mdi-magnify"
      @click:clear="searchPhrase = ''"
    />
    <TransitionGroup
      tag="div"
      name="card-grid"
      class="v-row v-row--density-default mt-5"
    >
      <v-col
        v-for="character in charactersList"
        :key="character.id"
        cols="6"
        lg="4"
      >
        <CharacterCard :character="character"/>
      </v-col>
    </TransitionGroup>

  </div>
</template>

<style scoped>
.card-grid-enter-active,
.card-grid-leave-active,
.card-grid-move {
  transition: opacity 0.3s ease, transform 0.3s ease;
}

.card-grid-enter-from {
  opacity: 0;
  transform: translateY(12px) scale(0.97);
}

.card-grid-leave-to {
  opacity: 0;
  transform: translateY(-8px) scale(0.97);
}
</style>
