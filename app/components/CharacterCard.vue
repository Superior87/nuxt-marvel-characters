<script setup lang="ts">
import type { CSSProperties } from "vue";

const { character, selected = false, selectable = true } = defineProps<{
  character: ICharacter;
  selected?: boolean;
  selectable?: boolean;
}>();
const emit = defineEmits<{ 'update:selected': [selected: boolean] }>();

function toggleSelection() {
  if (!selectable) return;
  emit('update:selected', !selected);
}

function handleKeydown(event: KeyboardEvent) {
  if (!selectable) return;
  if (event.key === 'Enter' || event.key === ' ') {
    event.preventDefault();
    toggleSelection();
  }
}

const styles = computed(() => {
  const stylesObj: CSSProperties = {
    borderStyle: 'solid',
    borderWidth: '1px',
  };
  if (character.alignment.includes('Lawful')) {
    stylesObj.borderTopColor = 'green';
    stylesObj.borderRightColor = 'green';
  } else if (character.alignment.includes('Chaotic')) {
    stylesObj.borderTopColor = 'red';
    stylesObj.borderRightColor = 'red';
  } else {
    stylesObj.borderTopColor = 'grey';
    stylesObj.borderRightColor = 'grey';
  }
  if (character.alignment.includes('Good')) {
    stylesObj.borderBottomColor = 'green';
    stylesObj.borderLeftColor = 'green';
  } else if (character.alignment.includes('Evil')) {
    stylesObj.borderBottomColor = 'red';
    stylesObj.borderLeftColor = 'red';
  } else {
    stylesObj.borderBottomColor = 'grey';
    stylesObj.borderLeftColor = 'grey';
  }
  return stylesObj;
});
</script>

<template>
  <v-card
    class="h-100"
    :class="{ 'cursor-pointer': selectable, 'character-card--selected': selectable && selected }"
    :style="styles"
    :role="selectable ? 'checkbox' : undefined"
    :aria-checked="selectable ? selected : undefined"
    :aria-label="selectable ? `${character.name}, ${selected ? 'selected' : 'not selected'}` : undefined"
    :tabindex="selectable ? 0 : undefined"
    @click="toggleSelection"
    @keydown="handleKeydown"
  >
    <v-icon
      v-if="selectable && selected"
      class="selected-icon"
      icon="mdi-check-circle"
      color="primary"
      aria-hidden="true"
    />
    <v-card-title>{{ character.name }}</v-card-title>
    <v-card-subtitle>{{ character.alterEgo.join(', ') }}</v-card-subtitle>
    <div class="d-flex flex-column mb-2">
      <div class="attr-label">
        Alignment
      </div>
      <div class="attr-value">
        {{ character.alignment }}
      </div>
    </div>
    <div class="d-flex flex-column mb-2">
      <div class="attr-label">
        Species
      </div>
      <div class="attr-value">
        {{ character.species }}
      </div>
    </div>
    <div class="d-flex flex-column mb-2">
      <div class="attr-label">
        Team affiliations
      </div>
      <div class="attr-value">
        <template v-if="character.teamAffiliations.length">
          <template
            v-for="(affiliation, index) in character.teamAffiliations"
            :key="affiliation"
          >
            <span v-if="index > 0" class="dot-separator" />
            {{ affiliation }}
          </template>
        </template>
        <template v-else>
          None
        </template>
      </div>
    </div>
    <div class="d-flex flex-column mb-2">
      <div class="attr-label">
        Abilities
      </div>
      <div class="attr-value">
        <template
          v-for="(ability, index) in character.abilities"
          :key="ability"
        >
          <span v-if="index > 0" class="dot-separator" />
          {{ ability }}
        </template>
      </div>
    </div>
  </v-card>
</template>

<style scoped lang="css">
.attr-label {
  color: #1A237E;
  font-size: 14px;
  text-transform: uppercase;
  font-weight: bold;
}

.selected-icon {
  position: absolute;
  top: 12px;
  right: 12px;
  z-index: 1;
}

.character-card--selected {
  background-color: rgba(var(--v-theme-primary), 0.08);
}

.dot-separator {
  display: inline-block;
  width: 4px;
  height: 4px;
  margin: 0 0.35em;
  vertical-align: middle;
  background-color: #1A237E;
  border-radius: 50%;
}

/*.attr-value {
  //font-style: italic;
}*/
</style>
