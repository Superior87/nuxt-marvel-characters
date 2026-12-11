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

const route = useRoute();
const router = useRouter();
const pageSize = 24;
const searchPhrase = ref(typeof route.query.search === 'string' ? route.query.search : '');
const debouncedSearchPhrase = ref(searchPhrase.value);
const currentPage = ref(parsePage(route.query.page));
const selectedCharacterIds = ref(new Set<ICharacter['id']>());
const selectedCharactersCount = computed(() => selectedCharacterIds.value.size);

const updateDebouncedSearchPhrase = debounce((value: string) => {
  debouncedSearchPhrase.value = value;
  currentPage.value = 1;
  void updateUrl({ page: 1, search: value }, 'replace');
}, 200);

watch(searchPhrase, (value) => {
  currentPage.value = 1;
  updateDebouncedSearchPhrase(value);
});

const searchPhraseLowerCase = computed(() => debouncedSearchPhrase.value.toLowerCase());

const charactersList = computed(() => {
  return (marvelCharacters.value as ICharacter[] ?? [])
    .filter(containsSearchPhrase)
    .sort((a, b) => a.name.localeCompare(b.name));
});

const pageCount = computed(() => Math.ceil(charactersList.value.length / pageSize));
const displayedCharacters = computed(() => {
  const start = (currentPage.value - 1) * pageSize;
  return charactersList.value.slice(start, start + pageSize);
});
const rangeStart = computed(() => charactersList.value.length === 0 ? 0 : (currentPage.value - 1) * pageSize + 1);
const rangeEnd = computed(() => Math.min(currentPage.value * pageSize, charactersList.value.length));

watch([pageCount, currentPage], ([count, page]) => {
  const normalizedPage = count === 0 ? 1 : Math.min(Math.max(page, 1), count);
  if (normalizedPage !== page) currentPage.value = normalizedPage;
});

watch(currentPage, (page, previousPage) => {
  if (page !== previousPage) void updateUrl({ page }, 'push');
});

function parsePage(value: unknown) {
  const page = Number(value);
  return Number.isInteger(page) && page > 0 ? page : 1;
}

function updateUrl(state: { page: number; search?: string }, method: 'push' | 'replace') {
  const query = { ...route.query };
  if (state.page === 1) delete query.page;
  else query.page = String(state.page);
  if (state.search !== undefined) {
    if (state.search) query.search = state.search;
    else delete query.search;
  }
  return router[method]({ query });
}

function scrollToTop() {
  window.scrollTo({
    left: 0,
    top: 0,
    behavior: "smooth",
  });
}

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
      <div class="d-flex flex-wrap align-center justify-center ga-2">
        <span class="text-body-small text-medium-emphasis" role="status" aria-live="polite">
          Showing {{ rangeStart }}–{{ rangeEnd }} of {{ charactersList.length }}
        </span>
        <v-pagination
          v-if="pageCount > 1"
          v-model="currentPage"
          :length="pageCount"
          density="compact"
          aria-label="Character pages"
        />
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
          v-for="character in displayedCharacters"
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
      <v-pagination
        v-if="pageCount > 1"
        v-model="currentPage"
        :length="pageCount"
        class="mt-8 mb-6"
        aria-label="Character pages"
        @update:model-value="scrollToTop"
      />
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
