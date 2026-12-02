<script setup lang="ts">
import Header from "@/components/Header.vue";
import router from "@/router";
import { useUserStore } from "@/stores/user";

const userStore = useUserStore();

(async () => {
  await userStore.ready;
  if (!userStore.user.id) {
    router.push("/login");
  }
})();
</script>

<template>
  <Header />
  <main class="page">
    <RouterView />
  </main>
</template>

<style scoped>
.page {
  --page-offset: var(--header-height);
  display: flex;
  flex-direction: column;
  gap: 16px;
  padding-top: var(--page-offset);
}
</style>
