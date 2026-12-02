<script setup lang="ts">
import { RouterLink, type RouteLocationRaw } from "vue-router";

type Variant = "primary";

withDefaults(defineProps<{
  variant?: Variant;
  type?: "button" | "submit" | "reset";
  to?: RouteLocationRaw;
}>(), {
  variant: "primary",
  type: "button",
});
</script>

<template>
  <RouterLink v-if="to" :to="to" class="btn" :class="`btn--${variant}`">
    <slot />
  </RouterLink>
  <button v-else :type="type" class="btn" :class="`btn--${variant}`">
    <slot />
  </button>
</template>

<style scoped>
.btn {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  height: 45px;
  padding-inline: 20px;
  cursor: pointer;
  border: 0;
  color: inherit;
  text-decoration: none;
  &:hover {
    filter: brightness(0.95);
  }
}

.btn--primary {
  background: var(--color-grey);
  font-weight: 600;
}
</style>
