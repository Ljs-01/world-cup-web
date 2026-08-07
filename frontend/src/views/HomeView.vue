<template>
  <div class="home">
    <h2>2026世界杯 · 赛事总览</h2>
    <el-tabs v-model="activeTab" @tab-change="loadMatches">
      <el-tab-pane v-for="group in groups" :key="group" :label="`${group}组`" :name="group" />
    </el-tabs>
    <MatchCard
      v-for="match in matches"
      :key="match.id"
      :match="match"
      @detail="goDetail"
      @predict="openPredict"
    />
    <PredictionForm
      v-model="showPredict"
      :match="selectedMatch"
      @close="showPredict = false"
      @submitted="showPredict = false"
    />
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { getMatches } from '../api/matches'
import MatchCard from '../components/MatchCard.vue'
import PredictionForm from '../components/PredictionForm.vue'

const router = useRouter()
const groups = ['A','B','C','D','E','F','G','H','I','J','K','L','M','N','O','P']
const activeTab = ref('A')
const matches = ref([])
const showPredict = ref(false)
const selectedMatch = ref({})

async function loadMatches() {
  const res = await getMatches({ stage: 'GROUP', group: activeTab.value })
  matches.value = res
}

function goDetail(id) { router.push(`/matches/${id}`) }
function openPredict(id) {
  selectedMatch.value = matches.value.find(m => m.id === id) || {}
  showPredict.value = true
}

onMounted(loadMatches)
</script>

<style scoped>
.home h2 { margin-bottom: 16px; }
</style>