<template>
  <div id="app">
    <NavBar v-if="showNav" />
    <div class="main-container">
      <router-view />
    </div>
  </div>
</template>

<script setup>
import { ref, watch } from 'vue'
import { useRoute } from 'vue-router'
import NavBar from './components/NavBar.vue'

const route = useRoute()
const showNav = ref(!route.path.startsWith('/teams/'))

watch(
  () => route.path,
  (path) => {
    showNav.value = !path.startsWith('/teams/')
  }
)
</script>

<style scoped>
.main-container {
  max-width: 1200px;
  margin: 0 auto;
  padding: 20px;
}
</style>