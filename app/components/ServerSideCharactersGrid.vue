<script setup lang="ts">
import debounce from 'lodash/debounce.js';
import { hasActiveCharacterFilters, type ICharacterFilters } from '#shared/types/character-filters';

const searchPhrase = ref('');
const debouncedSearchPhrase = ref('');
const aiFilters = ref<ICharacterFilters | null>(null);
const isParsingQuery = ref(false);
const aiInterpretationFailed = ref(false);
let parseRequestId = 0;
let parseAbortController: AbortController | null = null;

const activeFilters = computed(() =>
  aiFilters.value && hasActiveCharacterFilters(aiFilters.value) ? aiFilters.value : null
);

async function applySearchMode(query: string) {
  const requestId = ++parseRequestId;
  parseAbortController?.abort();
  parseAbortController = null;

  if (!isAiSearchQuery(query)) {
    aiFilters.value = null;
    aiInterpretationFailed.value = false;
    isParsingQuery.value = false;
    return;
  }

  isParsingQuery.value = true;
  aiInterpretationFailed.value = false;

  const controller = new AbortController();
  parseAbortController = controller;

  try {
    const filters = await $fetch<ICharacterFilters>('/api/characters/parse', {
      query: { q: query },
      signal: controller.signal
    });

    if (requestId !== parseRequestId) return;

    aiFilters.value = hasActiveCharacterFilters(filters) ? filters : null;
  } catch {
    if (requestId !== parseRequestId || controller.signal.aborted) return;
    aiFilters.value = null;
    aiInterpretationFailed.value = true;
  } finally {
    if (requestId === parseRequestId) isParsingQuery.value = false;
  }
}

const updateDebouncedSearchPhrase = debounce((value: string) => {
  debouncedSearchPhrase.value = value;
  void applySearchMode(value);
}, 450);

watch(searchPhrase, (value) => {
  updateDebouncedSearchPhrase(value);
});

onBeforeUnmount(() => {
  updateDebouncedSearchPhrase.cancel();
  parseAbortController?.abort();
});

const {
  data: characters,
  error: charactersError,
  pending: isLoadingCharacters,
} = await useFetch<ICharacter[]>('/api/characters', {
  query: computed(() => ({
    q: debouncedSearchPhrase.value,
    filters: activeFilters.value ? JSON.stringify(activeFilters.value) : undefined
  })),
});

const charactersList = computed(() => characters.value ?? []);

const filterChips = computed(() => {
  const filters = activeFilters.value;
  if (!filters) return [];

  const chips: { label: string; value: string }[] = [];
  if (filters.name) chips.push({ label: 'name', value: filters.name });
  if (filters.alterEgo) chips.push({ label: 'alter ego', value: filters.alterEgo });
  if (filters.species) chips.push({ label: 'species', value: filters.species });
  if (filters.alignment) chips.push({ label: 'alignment', value: filters.alignment });
  for (const ability of filters.abilities) chips.push({ label: 'ability', value: ability });
  for (const team of filters.teamAffiliations) chips.push({ label: 'team', value: team });
  if (filters.match === 'any') chips.push({ label: 'match', value: 'any' });
  return chips;
});
</script>

<template>
  <div>
    <v-text-field
      v-model="searchPhrase"
      clearable
      label="Search characters"
      prepend-inner-icon="mdi-magnify"
      append-inner-icon="mdi-creation"
      :loading="isParsingQuery"
      @click:clear="searchPhrase = ''"
    />

    <div v-if="filterChips.length" class="d-flex flex-wrap align-center ga-1 mt-1">
      <span class="text-caption text-medium-emphasis">AI interpreted</span>
      <v-chip
        v-for="chip in filterChips"
        :key="`${chip.label}:${chip.value}`"
        size="small"
        variant="tonal"
        density="compact"
      >
        {{ chip.label }}: {{ chip.value }}
      </v-chip>
    </div>
    <div v-if="aiInterpretationFailed" class="text-caption text-error mt-1">
      AI interpretation unavailable. Showing regular search results.
    </div>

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
