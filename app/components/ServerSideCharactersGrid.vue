<script setup lang="ts">
import lodash from 'lodash'
import type { ICharacter } from '#shared/types/character'
import type { CharacterFilters } from '#shared/types/character-filters'
import { createSearchRequestGuard, shouldUseAiSearch } from '#shared/utils/character-search'

interface CharacterInterpretationResponse {
  filters: CharacterFilters
  unsupported: string[]
  characters: ICharacter[]
}

interface InterpretationPill {
  key: string
  label: string
  value: string
}

const searchPhrase = ref('')
const plainSearchPhrase = ref('')
const isDebouncingSearch = ref(false)
const isAiSearch = ref(false)
const isLoadingAiSearch = ref(false)
const aiSearchError = ref('')
const aiSearchResult = ref<CharacterInterpretationResponse | null>(null)
const aiSearchRequests = createSearchRequestGuard()

const updateSearch = lodash.debounce((value: string) => {
  const query = value.trim()
  isDebouncingSearch.value = false

  if (shouldUseAiSearch(query)) {
    isAiSearch.value = true
    void runAiSearch(query)
  } else {
    isAiSearch.value = false
    plainSearchPhrase.value = query
    void refreshCharacters()
  }
}, 500)

watch(searchPhrase, () => {
  aiSearchRequests.invalidate()
  aiSearchResult.value = null
  aiSearchError.value = ''
  isLoadingAiSearch.value = false
  isAiSearch.value = false
  isDebouncingSearch.value = true
  updateSearch(searchPhrase.value)
}, { flush: 'sync' })

const {
  data: characters,
  error: charactersError,
  pending: isLoadingCharacters,
  refresh: refreshCharacters
} = await useFetch<ICharacter[]>('/api/characters', {
  query: computed(() => ({ q: plainSearchPhrase.value })),
  dedupe: 'cancel',
  watch: false
})

const charactersList = computed(() => isAiSearch.value
  ? aiSearchResult.value?.characters ?? []
  : characters.value ?? [])
const isLoadingSearch = computed(() => isDebouncingSearch.value
  || (isAiSearch.value ? isLoadingAiSearch.value : isLoadingCharacters.value))
const searchError = computed(() => isAiSearch.value ? aiSearchError.value : charactersError.value)
const unsupportedConditions = computed(() => aiSearchResult.value?.unsupported ?? [])
const interpretedPills = computed(() => {
  const filters = aiSearchResult.value?.filters
  if (!filters) return []

  const pills: InterpretationPill[] = []
  const addPill = (label: string, value: string | null) => {
    if (value?.trim()) pills.push({ key: `${label}-${value}`, label, value })
  }

  addPill('Name', filters.name)
  addPill('Alter ego', filters.alterEgo)
  addPill('Species', filters.species)
  addPill('Alignment', filters.alignment)
  filters.abilities.forEach((ability) => addPill('Ability', ability))
  filters.teamAffiliations.forEach((team) => addPill('Team', team))

  return pills
})
const hasNoInterpretedFilters = computed(() => Boolean(
  aiSearchResult.value
  && interpretedPills.value.length === 0
  && unsupportedConditions.value.length === 0
))

async function runAiSearch(query: string) {
  const request = aiSearchRequests.start()
  isLoadingAiSearch.value = true
  aiSearchError.value = ''

  try {
    const response = await $fetch<CharacterInterpretationResponse>('/api/characters/interpret', {
      method: 'POST',
      body: { query },
      signal: request.signal
    })

    if (aiSearchRequests.isCurrent(request.generation) && searchPhrase.value.trim() === query) {
      aiSearchResult.value = response
    }
  } catch {
    if (aiSearchRequests.isCurrent(request.generation) && !request.signal.aborted) {
      aiSearchError.value = 'Natural-language search could not be completed. Please try again.'
    }
  } finally {
    if (aiSearchRequests.isCurrent(request.generation)) {
      isLoadingAiSearch.value = false
    }
  }
}

function retryAiSearch() {
  const query = searchPhrase.value.trim()
  if (shouldUseAiSearch(query)) void runAiSearch(query)
}

onBeforeUnmount(() => {
  updateSearch.cancel()
  aiSearchRequests.invalidate()
})
</script>

<template>
  <div>
    <v-text-field
      v-model="searchPhrase"
      clearable
      label="Search characters"
      prepend-inner-icon="mdi-magnify"
      append-inner-icon="mdi-auto-awesome"
      aria-label="Search characters by name or describe character attributes for AI filtering"
      :loading="isLoadingSearch"
      @click:clear="searchPhrase = ''"
    />

    <div
      v-if="interpretedPills.length > 0"
      class="d-flex flex-wrap align-center ga-2 mt-2"
      role="group"
      aria-label="AI interpreted filters"
    >
      <span class="text-body-small text-medium-emphasis">AI interpreted:</span>
      <v-chip
        v-for="pill in interpretedPills"
        :key="pill.key"
        size="small"
      >
        {{ pill.label }}: {{ pill.value }}
      </v-chip>
    </div>

    <div
      v-if="isAiSearch && unsupportedConditions.length > 0 && aiSearchResult"
      class="mt-3 text-medium-emphasis"
      role="status"
      aria-live="polite"
    >
      Some requested conditions could not be represented, so no incomplete results are shown:
      {{ unsupportedConditions.join('; ') }}
    </div>
    <div
      v-else-if="isAiSearch && hasNoInterpretedFilters"
      class="mt-3 text-medium-emphasis"
      role="status"
      aria-live="polite"
    >
      No supported character attributes were identified. Try a name or describe an ability, species, alignment, or team.
    </div>

    <div v-if="isLoadingSearch" class="mt-5" role="status" aria-live="polite" aria-atomic="true">
      {{ isDebouncingSearch ? 'Preparing search...' : isAiSearch ? 'Interpreting your search...' : 'Loading characters...' }}
    </div>
    <div v-else-if="searchError" class="mt-5 text-error" role="alert">
      <span>{{ isAiSearch ? aiSearchError : 'Unable to load characters. Please try again.' }}</span>
      <v-btn
        v-if="isAiSearch"
        class="ms-2"
        size="small"
        variant="text"
        @click="retryAiSearch"
      >
        Retry
      </v-btn>
    </div>

    <template v-else>
      <div
        v-if="charactersList.length === 0 && !unsupportedConditions.length && !hasNoInterpretedFilters"
        class="mt-5 text-medium-emphasis"
        role="status"
        aria-live="polite"
      >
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
