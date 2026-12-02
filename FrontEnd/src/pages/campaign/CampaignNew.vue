<script setup lang="ts">
import router from "@/router";
import { useUserStore } from "@/stores/user";
import { API_URL } from "@/api";
import { ref, reactive } from "vue";

import SplitLayout from "@/components/layouts/SplitLayout.vue";
import ButtonLayout from "@/components/base/ButtonLayout.vue";

const userStore = useUserStore();

const form = reactive({
  name: "",
  private: false,
  rules: []
});

const errors = ref({});

async function handleSubmit() {
  errors.value = {};

  if (!form.name) {
    errors.value.name = "Le nom est requis";
  }

  if (Object.keys(errors.value).length === 0) {
    try {
      await fetch(`${API_URL}/campaigns`, {
        method: "POST",
        headers: {
          "Authorization": `Bearer ${userStore.token}`,
          "Content-Type": "application/json"
        },
        body: JSON.stringify({
          name: form.name,
          privacy: form.private,
          ruleIDs: form.rules
        })
      }).then(async res => {
        const data = await res.json();
        if (res.ok) {
          if (!userStore.activeCampaign.id) {
            userStore.activeCampaign = data;
            window.location.href = "/campaigns";
          } else {
            router.push("/campaigns");
          }
        } else {
          errors.value.global = data.message;
        }
      });
    } catch (error) {
      errors.value.global = "Une erreur est survenu";
    }
  }
}

// @TODO : mock
const rules = [{
  id: 1,
  name: 'test1',
  description: 'desc1'
}, {
  id: 2,
  name: 'test2',
  description: 'desc2'
}];

</script>

<template>
  <SplitLayout>
    <div class="form-page">
      <div class="form-page__intro">
        <h1>Créer une nouvelle campagne</h1>
        <p>
          Lorem ipsum dolor sit amet, consectetur adipiscing elit. Integer quis
          tellus, facilisis hendrerit ex. Nam molestie lacus sed elementum pharetra.
        </p>
      </div>

      <form class="form-page__form" novalidate @submit.prevent="handleSubmit">
        <p v-if="errors.global" class="error">{{ errors.global }}</p>

        <div class="field">
          <label for="name">Nom de la campagne</label>
          <input id="name" name="name" v-model.trim="form.name" />
          <span v-if="errors.name" class="error">{{ errors.name }}</span>
        </div>

        <div hidden>
          <label for="private">Private ?</label>
          <input id="private" name="private" type="checkbox" v-model="form.private" />
        </div>

        <details class="rules" open>
          <summary class="rules__toggle">Règles</summary>
          <div class="rules__list">
            <label v-for="rule in rules" :key="rule.id" class="rules__item">
              <input type="checkbox" name="rules[]" :value="rule.id" v-model="form.rules" />
              {{ rule.name }}
            </label>
          </div>
          <span v-if="errors.rules" class="error">{{ errors.rules }}</span>
        </details>

        <ButtonLayout type="submit" class="form-page__submit">Créer la campagne</ButtonLayout>
      </form>
    </div>
  </SplitLayout>
</template>


<style scoped>
.rules__toggle {
  display: inline-flex;
  align-items: center;
  gap: 8px;
  font-size: 1.25rem;
  font-weight: 500;
  list-style: none;
  cursor: pointer;

  &::-webkit-details-marker {
    display: none;
  }

  &::after {
    content: "";
    width: 8px;
    height: 8px;
    border-right: 2px solid;
    border-bottom: 2px solid;
    rotate: 45deg;
    translate: 0 -2px;
    transition: rotate 150ms;
  }
}

.rules[open] .rules__toggle::after {
  rotate: 225deg;
  translate: 0 2px;
}

.rules__list {
  display: flex;
  flex-direction: column;
  gap: 12px;
  margin-top: 12px;
}

.rules__item {
  display: flex;
  align-items: center;
  gap: 12px;
  cursor: pointer;

  input {
    width: 16px;
    height: 16px;
    accent-color: var(--color-black);
  }
}
</style>
