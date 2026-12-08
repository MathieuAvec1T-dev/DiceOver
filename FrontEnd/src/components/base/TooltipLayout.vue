<script setup lang="ts">
import { useId } from "vue";

defineProps<{
  text: string;
}>();

// Unique id linking the trigger to its bubble for screen readers
const id = useId();
</script>

<template>
  <span class="tooltip" tabindex="0" :aria-describedby="id">
    <slot />
    <span :id="id" role="tooltip" class="tooltip__bubble">{{ text }}</span>
  </span>
</template>

<style scoped>
.tooltip {
  position: relative;
  display: inline-block;
  cursor: help;
}

.tooltip__bubble {
  position: absolute;
  top: calc(100% + 4px);
  left: 0;
  z-index: 1;
  width: max-content;
  max-width: 280px;
  padding: 8px 12px;
  background: var(--color-grey);
  font-size: 0.875rem;
  visibility: hidden;
  opacity: 0;
  transition: opacity 0.15s, visibility 0.15s;
  pointer-events: none;
}

.tooltip:is(:hover, :focus-visible) .tooltip__bubble {
  visibility: visible;
  opacity: 1;
}
</style>
