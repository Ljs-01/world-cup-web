<template>
  <div class="match-detail" v-if="match">
    <h2>{{ match.homeTeamName }} vs {{ match.awayTeamName }}</h2>
    <el-descriptions :column="2" border>
      <el-descriptions-item label="阶段">{{ stageText }}</el-descriptions-item>
      <el-descriptions-item label="时间">{{ formattedDate }}</el-descriptions-item>
      <el-descriptions-item label="状态">
        <el-tag :type="statusType">{{ statusText }}</el-tag>
      </el-descriptions-item>
      <el-descriptions-item label="比分">
        <template v-if="match.status === 'FINISHED'">
          <strong>{{ match.homeScore }} : {{ match.awayScore }}</strong>
        </template>
        <template v-else>未开始</template>
      </el-descriptions-item>
    </el-descriptions>
    <el-button v-if="match.status === 'FINISHED'" type="primary" @click="showPredict = true" style="margin-top: 16px">
      预测比分
    </el-button>
    <PredictionForm
      v-model="showPredict"
      :match="match"
      @close="showPredict = false"
      @submitted="showPredict = false"
    />
    <DiscussionSection :matchId="match.id" />
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { useRoute } from 'vue-router'
import { getMatchDetail } from '../api/matches'
import PredictionForm from '../components/PredictionForm.vue'
import DiscussionSection from '../components/DiscussionSection.vue'

const route = useRoute()
const match = ref(null)
const showPredict = ref(false)

const statusType = computed(() => {
  const map = { FINISHED: 'success', SCHEDULED: 'info', LIVE: 'danger' }
  return map[match.value?.status] || 'info'
})
const statusText = computed(() => {
  const map = { FINISHED: '已结束', SCHEDULED: '未开始', LIVE: '进行中' }
  return map[match.value?.status] || match.value?.status
})
const stageText = computed(() => {
  const map = { GROUP: '小组赛', R32: '1/16决赛', R16: '1/8决赛', QF: '1/4决赛', SF: '半决赛', FINAL: '决赛' }
  return map[match.value?.stage] || match.value?.stage
})
const formattedDate = computed(() => {
  if (!match.value?.matchDate) return ''
  return new Date(match.value.matchDate).toLocaleString('zh-CN')
})

onMounted(async () => {
  match.value = await getMatchDetail(route.params.id)
})
</script>