<script setup lang="ts">
import { useUserStore } from "@/stores/user";
import { API_URL } from "@/api";
import { ref } from "vue";
import { RouterLink, useRoute } from "vue-router";
import SplitLayout from "@/components/layouts/SplitLayout.vue";
import ButtonLayout from "@/components/base/ButtonLayout.vue";

const roleLabels: Record<string, string> = {
  Owner: "Maître du jeu",
  Admin: "Administrateur",
  Player: "Joueur",
};
const error = ref(null);
const route = useRoute();
const userStore = useUserStore();
const campaign = ref({});
const myRole = ref();

fetch(`${API_URL}/campaigns/id/${route.params.id}`, {
  method: "GET",
  headers : {
    "Authorization": `Bearer ${userStore.token}`
  }
}).then(async res => {
  const data = await res.json();
  if (res.ok) {
    campaign.value = data;
    myRole.value = data.campaignUsers.find(user => user.id == userStore.user.id);
  } else {
    error.value = data.message;
  }
});

</script>

<template>
  <SplitLayout>
    <div class="campaign">
      <h1>{{ campaign.name }}</h1>
      <p v-if="error" class="error">{{ error }}</p>

      <section class="campaign__players">
        <h2>Joueurs</h2>
        <ul>
          <li v-for="player in campaign.campaignUsers" :key="player.id">
            {{ player.username }} - {{ roleLabels[player.role] ?? player.role }}
            <template v-if="myRole && myRole.role == 'Owner' && player.id != userStore.user.id">
              <button v-if="player.role != 'Admin'" type="button" class="campaign__player-action">
                Nommer administrateur
              </button>
              <button v-else type="button" class="campaign__player-action">
                Retirer administrateur
              </button>
            </template>
          </li>
        </ul>
      </section>

      <div class="campaign__actions">
        <ButtonLayout v-if="campaign.id && !myRole" :to="`/campaign/${route.params.id}/join`">
          Rejoindre la campagne
        </ButtonLayout>
        <ButtonLayout :to="`/campaign/${route.params.id}/rules`">
          Voir les règles de la campagne
        </ButtonLayout>
      </div>
    </div>
  </SplitLayout>
</template>


<style scoped>
.campaign {
  display: flex;
  flex-direction: column;
  gap: 40px;
  width: 100%;
  max-width: 540px;

  h1 {
    font-size: 2rem;
    line-height: 1.2;
  }
}

.campaign__players {
  display: flex;
  flex-direction: column;
  gap: 8px;

  h2 {
    font-size: 1.25rem;
    font-weight: 500;
  }

  ul {
    display: flex;
    flex-direction: column;
    gap: 8px;
    padding-left: 24px;
  }
}

.campaign__player-action {
  margin-left: 8px;
  font-size: 0.875rem;
  cursor: pointer;
}

.campaign__actions {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 40px;
}
</style>
