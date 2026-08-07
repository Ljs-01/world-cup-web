<template>
  <div class="bracket">
    <h2>淘汰赛对阵图</h2>
    <div v-for="stage in stages" :key="stage.key" class="stage-section">
      <h3>{{ stage.label }}</h3>
      <div class="bracket-matches">
        <div v-for="m in getMatchesByStage(stage.key)" :key="m.id" class="bracket-match">
          <span :class="{ winner: m.winner === 'HOME' }">{{ m.homeTeamName }}</span>
          <span class="score" v-if="m.homeScore != null">{{ m.homeScore }} : {{ m.awayScore }}</span>
          <span class="score" v-else>vs</span>
          <span :class="{ winner: m.winner === 'AWAY' }">{{ m.awayTeamName }}</span>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { getBracket } from '../api/matches'

const stages = [
  { key: 'R32', label: '1/16决赛' },
  { key: 'R16', label: '1/8决赛' },
  { key: 'QF', label: '1/4决赛' },
  { key: 'SF', label: '半决赛' },
  { key: '3RD', label: '三四名决赛' },
  { key: 'FINAL', label: '决赛' }
]

const matches = ref([])

function getMatchesByStage(stage) {
  return matches.value.filter(m => m.stage === stage)
}

onMounted(async () => {
  matches.value = await getBracket()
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
</style>