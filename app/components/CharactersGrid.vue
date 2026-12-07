<script setup lang="ts">
import { debounce } from "lodash";

const retryLimit = 3;
const initialRetryDelay = 1000;

const {
  data: marvelCharacters,
  error: charactersError,
  pending: isLoadingCharacters,
} = await useFetch('/api/characters', {
  retry: retryLimit,
  retryDelay: ({ options }) => initialRetryDelay * 2 ** (retryLimit - Number(options.retry)),
  timeout: 5000,
});

const searchPhrase = ref('');
const debouncedSearchPhrase = ref('');
const selectedCharacterIds = ref(new Set<ICharacter['id']>());
const selectedCharactersCount = computed(() => selectedCharacterIds.value.size);

const updateDebouncedSearchPhrase = debounce((value: string) => {
  debouncedSearchPhrase.value = value;
}, 200);

watch(searchPhrase, updateDebouncedSearchPhrase);

const searchPhraseLowerCase = computed(() => debouncedSearchPhrase.value.toLowerCase());

const charactersList = computed(() => {
  return (marvelCharacters.value as ICharacter[] ?? [])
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

function toggleCharacterSelection(characterId: ICharacter['id'], selected: boolean) {
  if (selected) {
    selectedCharacterIds.value.add(characterId);
  } else {
    selectedCharacterIds.value.delete(characterId);
  }
}
</script>

<template>
  <div>
    <v-text-field
      v-model="searchPhrase"
      clearable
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
      <div>
        Found {{ charactersList.length }} characters
      </div>
      <div class="mb-2" role="status" aria-live="polite">
        {{ selectedCharactersCount }} characters selected
      </div>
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
            :selected="selectedCharacterIds.has(character.id)"
            @update:selected="toggleCharacterSelection(character.id, $event)"
          />
        </v-col>
      </TransitionGroup>
    </template>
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
