<script setup lang="ts">
import TooltipLayout from "@/components/base/TooltipLayout.vue";

import { useUserStore } from "@/stores/user";
import { API_URL } from "@/api";
import { ref } from "vue";
import { useRoute } from "vue-router";

const route = useRoute();
const userStore = useUserStore();

const error = ref(null);
const tags = ref([]);


fetch(`${API_URL}/campaigns/rules/tags/${route.params.id}`, {
  method: "GET",
  headers: {
    "Authorization": `Bearer ${userStore.token}`
  }
}).then(async res => {
  const data = await res.json();
  if (res.ok) {
    tags.value = data;
  } else {
    error.value = data.message;
  }
});
</script>

<template>
  <div class="rules">
    <h1>Règles de la campagne</h1>
    <p v-if="error" class="error">{{ error }}</p>

    <div class="rules__groups">
      <section v-for="tag in tags" :key="tag.id" class="rules__group">
        <h2>{{ tag.name }}</h2>
        <ul>
          <li v-for="rule in tag.rules" :key="rule.id">
            <TooltipLayout :text="rule.description">{{ rule.name }}</TooltipLayout>
          </li>
        </ul>
      </section>
    </div>
  </div>
</template>


<style scoped>
.rules {
  display: flex;
  flex-direction: column;
  gap: 40px;
  padding: 20px;

  & h1 {
    font-size: 2rem;
  }
}

/* As many columns as fit, wraps on its own on small screens */
.rules__groups {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(220px, 1fr));
  gap: 40px;
}

.rules__group {
  & h2 {
    margin-bottom: 16px;
    font-size: 1.25rem;
    font-weight: 500;
  }

  & ul {
    display: flex;
    flex-direction: column;
    gap: 8px;
    padding-left: 24px;
  }
}

.rule {
  position: relative;
  width: fit-content;
  cursor: help;
}

</style>
