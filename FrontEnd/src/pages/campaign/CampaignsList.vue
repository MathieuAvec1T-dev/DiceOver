<script setup lang="ts">
import { useUserStore } from "@/stores/user";
import { API_URL } from "@/api";
import { ref } from "vue";

import SplitLayout from "@/components/layouts/SplitLayout.vue";
import ButtonLayout from "@/components/base/ButtonLayout.vue";

const userStore = useUserStore();

const error = ref(null);
const campaigns = ref([]);

(async () => {
  await userStore.ready;
  if (userStore.user.id) {
    fetch(`${API_URL}/campaigns/user/${userStore.user.id}?addPrivate=true`, {
      method: "GET",
      headers: {
        "Authorization": `Bearer ${userStore.token}`,
      }
    }).then(async res => {
      const data = await res.json();
      if (res.ok) {
        campaigns.value = data;
      } else {
        error.value = data.message;
      }
    });
  }
})();
</script>

<template>
  <SplitLayout>
    <div class="campaigns">
      <h1>Vos campagnes</h1>

      <p v-if="error" class="error">{{ error }}</p>

      <ul v-if="campaigns.length" class="campaigns__list" role="list">
        <li v-for="campaign in campaigns" :key="campaign.id" class="campaign-card">
          <div class="campaign-card__info">
            <RouterLink :to="`/campaign/${campaign.id}`" class="campaign-card__name">
              {{ campaign.name }}
            </RouterLink>
            <span>
              {{ campaign.campaignUsers.length }}
              joueur{{ campaign.campaignUsers.length > 1 ? "s" : "" }}
            </span>
            <!-- TODO: link to the campaign rules once their page exists -->
            <RouterLink :to="`/campaign/${campaign.id}/rules`" class="campaign-card__rules">Voir les règles</RouterLink>
          </div>

          <div class="campaign-card__characters">
            <span class="campaign-card__label">Vos personnages</span>
            <!-- TODO: characters are not returned by the API yet -->
            <ul role="list">
              <li>personnage 1</li>
              <li>personnage 2</li>
            </ul>
          </div>
        </li>
      </ul>
      <p v-else>Aucune campagne pour le moment.</p>

      <ButtonLayout to="/campaign/new" class="campaigns__create">Créer une campagne</ButtonLayout>
    </div>
  </SplitLayout>
</template>

<style scoped>
.campaigns {
  display: flex;
  flex-direction: column;
  gap: 32px;
  width: 100%;
  max-width: 540px;

  h1 {
    font-size: 2rem;
    line-height: 1.2;
  }
}

.campaigns__list {
  display: flex;
  flex-direction: column;
  gap: 16px;
  padding: 0;
  list-style: none;
  max-height: min(600px, 60dvh);
  overflow-y: auto;
  overscroll-behavior: contain;
  scrollbar-gutter: stable;
}

@media (max-width: 768px) {
  .campaigns__list {
    max-height: none;
    overflow-y: visible;
  }
}

.campaign-card {
  position: relative;
  display: flex;
  justify-content: space-between;
  gap: 16px;
  padding: 12px;
  background: var(--color-grey);
  font-size: 0.875rem;

  &:hover {
    filter: brightness(0.97);
  }

  &:has(.campaign-card__name:focus-visible) {
    outline: 2px solid var(--color-black);
    outline-offset: 2px;
  }

  ul {
    padding: 0;
    list-style: none;
  }
}

.campaign-card__info,
.campaign-card__characters {
  display: flex;
  flex-direction: column;
  gap: 4px;
}

.campaign-card__characters {
  text-align: right;
}

.campaign-card__name,
.campaign-card__label {
  font-weight: 700;
}

.campaign-card__name {
  color: inherit;
  text-decoration: none;

  &::after {
    content: "";
    position: absolute;
    inset: 0;
  }

  &:focus-visible {
    outline: none;
  }
}

.campaign-card__rules {
  position: relative;
  z-index: 1;
  color: inherit;
}

.campaigns__create {
  align-self: center;
}
</style>
