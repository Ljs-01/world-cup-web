<template>
  <div class="bracket">
    <h2>淘汰赛对阵图</h2>
    <div v-if="loading" class="loading-wrap"><el-icon class="is-loading"><Loading /></el-icon><span>加载中...</span></div>
    <div v-for="stage in knockoutStages" :key="stage.key" class="stage-section">
      <h3>{{ stage.label }}</h3>
      <div class="bracket-matches" v-if="getMatchesByStage(stage.key).length > 0">
        <div v-for="m in getMatchesByStage(stage.key)" :key="m.id" class="bracket-match">
          <span :class="{ winner: m.winner === 'HOME' }">{{ m.homeTeamName }}</span>
          <span class="score" v-if="m.homeScore != null">{{ m.homeScore }} : {{ m.awayScore }}</span>
          <span class="score" v-else>vs</span>
          <span :class="{ winner: m.winner === 'AWAY' }">{{ m.awayTeamName }}</span>
        </div>
      </div>
      <el-empty v-else :description="`暂无${stage.label}数据`" :image-size="60" />
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { getBracket } from '../api/matches'
import { STAGES } from '../constants'

const knockoutStages = computed(() => STAGES.filter(s => s.key !== 'GROUP'))
const matches = ref([])
const loading = ref(false)

function getMatchesByStage(stage) {
  return matches.value.filter(m => m.stage === stage)
}

onMounted(async () => {
  loading.value = true
  try {
    matches.value = await getBracket() || []
  } catch (e) {
    matches.value = []
  } finally {
    loading.value = false
  }
})
</script>

<style scoped>
.stage-section { margin-bottom: 24px; }
.stage-section h3 { margin-bottom: 12px; color: #409EFF; }
.bracket-matches { display: flex; flex-wrap: wrap; gap: 12px; }
.bracket-match { display: flex; align-items: center; gap: 12px; padding: 8px 16px; background: #fff; border-radius: 6px; border: 1px solid #ebeef5; }
.bracket-match span { font-size: 14px; }
.score { font-weight: bold; color: #409EFF; }
.winner { font-weight: bold; color: #f56c6c; }
.loading-wrap { text-align: center; padding: 40px; color: #909399; }
.loading-wrap span { margin-left: 8px; }
</style>