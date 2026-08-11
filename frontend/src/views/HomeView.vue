<template>
  <div class="home">
    <h2>2026世界杯 · 赛事总览</h2>
    <el-tabs v-model="activeTab" @tab-change="loadMatches">
      <el-tab-pane v-for="group in GROUPS" :key="group" :label="`${group}组`" :name="group" />
    </el-tabs>
    <div v-if="loading" class="loading-wrap"><el-icon class="is-loading"><Loading /></el-icon><span>加载中...</span></div>
    <el-empty v-else-if="matches.length === 0" description="暂无比赛数据" />
    <MatchCard
      v-for="match in matches"
      :key="match.id"
      :match="match"
      @detail="goDetail"
      @predict="openPredict"
      @teamDetail="goTeam"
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
import { GROUPS } from '../constants'
import MatchCard from '../components/MatchCard.vue'
import PredictionForm from '../components/PredictionForm.vue'

const router = useRouter()
const activeTab = ref('A')
const matches = ref([])
const showPredict = ref(false)
const selectedMatch = ref({})
const loading = ref(false)

async function loadMatches() {
  loading.value = true
  try {
    const res = await getMatches({ stage: 'GROUP', group: activeTab.value })
    matches.value = res.list || []
  } catch (e) {
    matches.value = []
  } finally {
    loading.value = false
  }
}

function goDetail(id) { router.push(`/matches/${id}`) }
function goTeam(id) { window.open(`/teams/${id}`, '_blank') }
function openPredict(id) {
  selectedMatch.value = matches.value.find(m => m.id === id) || {}
  showPredict.value = true
}

onMounted(loadMatches)
</script>

<style scoped>
.home h2 { margin-bottom: 16px; }
.loading-wrap { text-align: center; padding: 40px; color: #909399; }
.loading-wrap span { margin-left: 8px; }
</style>