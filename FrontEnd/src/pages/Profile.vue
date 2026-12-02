<script setup lang="ts">
import { useUserStore } from "@/stores/user";
import { API_URL } from "@/api";
import { reactive, ref } from "vue";

import SplitLayout from "@/components/layouts/SplitLayout.vue";
import ButtonLayout from "@/components/base/ButtonLayout.vue";

const userStore = useUserStore();

const form = reactive({
  email: "",
  username: "",
  password: ""
});

(async () => {
  await userStore.ready;
  form.email = userStore.user.email;
  form.username = userStore.user.username;
})();

const errors = ref({});
const success = ref(false);

async function handleSubmit() {
  errors.value = {};
  success.value = false;

  fetch(`${API_URL}/users/edit`, {
    method: "POST",
    headers: {
      "Authorization": `Bearer ${userStore.token}`,
      "Content-Type": "application/json"
    },
    body: JSON.stringify({
      email: form.email,
      username: form.username,
      password: form.password || null
    })
  }).then(async res => {
    const data = await res.json();
    if (res.ok) {
      userStore.user = data;
      form.password = "";
      success.value = true;
    } else {
      errors.value.global = data.message;
    }
  });
}
</script>


<template>
  <SplitLayout>
    <div class="form-page">
      <div class="form-page__intro">
        <h1>Mon profil</h1>
      </div>

      <form class="form-page__form" novalidate @submit.prevent="handleSubmit">
        <p v-if="errors.global" class="error">{{ errors.global }}</p>
        <p v-if="success" class="profile__success" role="status">Profil mis à jour.</p>

        <div class="field">
          <label for="email">Adresse mail</label>
          <input id="email" name="email" type="email" autocomplete="email" v-model.trim="form.email" />
          <span v-if="errors.email" class="error">{{ errors.email }}</span>
        </div>

        <div class="field">
          <label for="username">Pseudo</label>
          <input id="username" name="username" autocomplete="username" v-model.trim="form.username" />
          <span v-if="errors.username" class="error">{{ errors.username }}</span>
        </div>

        <div class="field">
          <label for="password">Mot de passe</label>
          <input id="password" name="password" type="password" autocomplete="new-password"
            placeholder="Laisser vide pour ne pas changer" v-model="form.password" />
          <span v-if="errors.password" class="error">{{ errors.password }}</span>
        </div>

        <ButtonLayout type="submit" class="form-page__submit">Enregistrer</ButtonLayout>
      </form>

      <RouterLink to="/logout" class="profile__logout">Déconnexion</RouterLink>
    </div>
  </SplitLayout>
</template>

<style scoped>
.profile__success {
  font-size: 0.875rem;
}

.profile__logout {
  align-self: center;
  font-size: 0.875rem;
  color: inherit;
}
</style>
