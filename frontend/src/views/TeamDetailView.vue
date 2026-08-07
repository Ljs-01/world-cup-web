<template>
  <div class="team-detail">
    <div v-if="loading" class="loading-wrap"><el-icon class="is-loading"><Loading /></el-icon><span>加载中...</span></div>
    <template v-else-if="team">
      <h2>{{ team.name }}</h2>
      <el-descriptions :column="2" border>
        <el-descriptions-item label="FIFA代码">{{ team.fifaCode }}</el-descriptions-item>
        <el-descriptions-item label="小组">{{ team.groupName }}组</el-descriptions-item>
      </el-descriptions>
      <h3 style="margin-top: 24px;">比赛记录</h3>
      <el-empty v-if="teamMatches.length === 0" description="暂无比赛数据" />
      <MatchCard v-for="m in teamMatches" :key="m.id" :match="m" @detail="goDetail" />
    </template>
    <el-empty v-else description="球队不存在" />
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { getMatches } from '../api/matches'
import MatchCard from '../components/MatchCard.vue'

const route = useRoute()
const router = useRouter()
const team = ref(null)
const teamMatches = ref([])
const loading = ref(false)

function goDetail(id) { router.push(`/matches/${id}`) }

onMounted(async () => {
  loading.value = true
  try {
    const allMatches = await getMatches({}) || []
    teamMatches.value = allMatches.filter(m =>
      m.homeTeamId == route.params.id || m.awayTeamId == route.params.id
    )
    if (teamMatches.value.length > 0) {
      const m = teamMatches.value[0]
      team.value = m.homeTeamId == route.params.id
        ? { id: m.homeTeamId, name: m.homeTeamName, fifaCode: '', groupName: m.groupName }
        : { id: m.awayTeamId, name: m.awayTeamName, fifaCode: '', groupName: m.groupName }
    }
  } catch (e) {
    team.value = null
  } finally {
    loading.value = false
  }
})
</script>

<style scoped>
.loading-wrap { text-align: center; padding: 40px; color: #909399; }
.loading-wrap span { margin-left: 8px; }
</style>