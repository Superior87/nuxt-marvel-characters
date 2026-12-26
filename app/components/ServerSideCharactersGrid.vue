<script setup lang="ts">
import { debounce } from 'lodash';

const searchPhrase = ref('');
const debouncedSearchPhrase = ref('');
const updateDebouncedSearchPhrase = debounce((value: string) => {
  debouncedSearchPhrase.value = value;
}, 200);

watch(searchPhrase, (value) => {
  updateDebouncedSearchPhrase(value);
});

onBeforeUnmount(() => {
  updateDebouncedSearchPhrase.cancel();
});

const {
  data: characters,
  error: charactersError,
  pending: isLoadingCharacters,
} = await useFetch<ICharacter[]>('/api/characters', {
  query: computed(() => ({ q: debouncedSearchPhrase.value })),
});

const charactersList = computed(() => characters.value ?? []);
</script>

<template>
  <div>
    <v-text-field
      v-model="searchPhrase"
      clearable
      label="Search characters"
      prepend-inner-icon="mdi-magnify"
      @click:clear="searchPhrase = ''"
    />

    <div v-if="isLoadingCharacters" class="mt-5" role="status" aria-live="polite">
      Loading characters...
    </div>
    <div v-else-if="charactersError" class="mt-5 text-error" role="alert">
      Unable to load characters. Please try again later.
    </div>

    <template v-else>
      <div v-if="charactersList.length === 0" class="mt-5 text-medium-emphasis" role="status">
        No characters found. Try adjusting your search.
      </div>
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
          <CharacterCard
            :character="character"
            :selectable="false"
          />
        </v-col>
      </TransitionGroup>
    </template>
  </div>
</template>

<style scoped lang="css">
/* NOTE: styles below are used by Transition component from Vuetify */
.card-grid {
  &-enter-active,
  &-leave-active,
  &-move {
    transition: opacity 0.3s ease, transform 0.3s ease;
  }

  &-enter-from {
    opacity: 0;
    transform: translateY(12px) scale(0.97);
  }

  &-leave-to {
    opacity: 0;
    transform: translateY(-8px) scale(0.97);
  }
}
</style>
