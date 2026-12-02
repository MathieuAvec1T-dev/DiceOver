<script setup lang="ts">
import router from "@/router";
import { API_URL } from "@/api";
import { useUserStore } from "@/stores/user";

const userStore = useUserStore();

fetch(`${API_URL}/users/auth/disconnect`, {
  method: "POST",
  headers: {
  "Authorization": `Bearer ${userStore.token}`,
  }
}).then(() => {
  userStore.user = {};
  userStore.setToken(null);
  router.push("/login");
});

</script>
