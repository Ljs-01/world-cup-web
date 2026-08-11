<template>
  <div class="matches">
    <h2>赛程列表</h2>
    <div class="filters">
      <el-select v-model="filterStage" placeholder="阶段" @change="loadMatches" style="width: 120px; margin-right: 12px;">
        <el-option v-for="s in STAGES" :key="s.key" :label="s.label" :value="s.key" />
      </el-select>
      <el-select v-if="filterStage === 'GROUP'" v-model="filterGroup" placeholder="小组" @change="loadMatches" style="width: 120px;">
        <el-option v-for="g in GROUPS" :key="g" :label="`${g}组`" :value="g" />
      </el-select>
    </div>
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
import { GROUPS, STAGES } from '../constants'
import MatchCard from '../components/MatchCard.vue'
import PredictionForm from '../components/PredictionForm.vue'

const router = useRouter()
const filterStage = ref('GROUP')
const filterGroup = ref('A')
const matches = ref([])
const showPredict = ref(false)
const selectedMatch = ref({})
const loading = ref(false)

async function loadMatches() {
  loading.value = true
  try {
    const params = { stage: filterStage.value }
    if (filterStage.value === 'GROUP') params.group = filterGroup.value
    const res = await getMatches(params)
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
.filters { margin-bottom: 16px; }
.loading-wrap { text-align: center; padding: 40px; color: #909399; }
.loading-wrap span { margin-left: 8px; }
</style>