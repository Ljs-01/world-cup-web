<template>
  <el-card class="match-card" shadow="hover">
    <div class="match-header">
      <el-tag :type="statusType" size="small">{{ statusText }}</el-tag>
      <span class="match-date">{{ formattedDate }}</span>
    </div>
    <div class="match-body">
      <div class="team home">
        <span class="team-name link" @click="$emit('teamDetail', match.homeTeamId)">{{ match.homeTeamName }}</span>
      </div>
      <div class="score">
        <template v-if="match.status === 'FINISHED'">
          <span class="score-num">{{ match.homeScore }}</span>
          <span class="score-divider">:</span>
          <span class="score-num">{{ match.awayScore }}</span>
        </template>
        <template v-else>
          <span class="vs">VS</span>
        </template>
      </div>
      <div class="team away">
        <span class="team-name link" @click="$emit('teamDetail', match.awayTeamId)">{{ match.awayTeamName }}</span>
      </div>
    </div>
    <div class="match-footer">
      <el-button size="small" @click="$emit('detail', match.id)">详情</el-button>
      <el-button v-if="match.status === 'FINISHED'" size="small" type="success" @click="$emit('predict', match.id)">预测</el-button>
    </div>
  </el-card>
</template>

<script setup>
import { computed } from 'vue'

const props = defineProps({
  match: { type: Object, required: true }
})

defineEmits(['detail', 'predict', 'teamDetail'])

const statusType = computed(() => {
  const map = { FINISHED: 'success', SCHEDULED: 'info', LIVE: 'danger' }
  return map[props.match.status] || 'info'
})

const statusText = computed(() => {
  const map = { FINISHED: '已结束', SCHEDULED: '未开始', LIVE: '进行中' }
  return map[props.match.status] || props.match.status
})

const formattedDate = computed(() => {
  if (!props.match.matchDate) return ''
  return new Date(props.match.matchDate).toLocaleString('zh-CN', {
    month: '2-digit', day: '2-digit', hour: '2-digit', minute: '2-digit'
  })
})
</script>

<style scoped>
.match-card { margin-bottom: 12px; }
.match-header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 12px; }
.match-date { color: #909399; font-size: 13px; }
.match-body { display: flex; align-items: center; justify-content: space-between; }
.team { flex: 1; text-align: center; }
.team-name { font-size: 16px; font-weight: 600; }
.team-name.link { cursor: pointer; color: #409EFF; }
.team-name.link:hover { text-decoration: underline; }
.score { flex: 0 0 120px; text-align: center; }
.score-num { font-size: 28px; font-weight: bold; color: #303133; }
.score-divider { margin: 0 8px; font-size: 24px; color: #909399; }
.vs { font-size: 24px; font-weight: bold; color: #409EFF; }
.match-footer { text-align: center; margin-top: 12px; }
</style>