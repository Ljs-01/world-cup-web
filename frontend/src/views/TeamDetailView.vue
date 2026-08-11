<template>
  <div class="team-detail">
    <div class="back-bar">
      <el-button text @click="goBack">
        <el-icon><ArrowLeft /></el-icon> 返回
      </el-button>
    </div>
    <div v-if="loading" class="loading-wrap"><el-icon class="is-loading"><Loading /></el-icon><span>加载中...</span></div>
    <template v-else-if="team">
      <h2>{{ team.name }}</h2>
      <el-descriptions :column="2" border>
        <el-descriptions-item label="FIFA代码">{{ team.fifaCode }}</el-descriptions-item>
        <el-descriptions-item label="小组">{{ team.groupName }}组</el-descriptions-item>
      </el-descriptions>

      <h3 style="margin-top: 24px;">教练团队</h3>
      <div v-if="coaches.length === 0" style="color: #909399;">暂无教练数据</div>
      <div v-else class="coach-list">
        <el-tag v-for="c in coaches" :key="c.id" type="info" size="large" style="margin: 4px;">
          {{ c.name }} · {{ c.role }}
        </el-tag>
      </div>

      <h3 style="margin-top: 24px;">球员大名单</h3>
      <el-empty v-if="players.length === 0" description="暂无球员数据" />
      <el-table v-else :data="players" stripe style="width: 100%" max-height="500">
        <el-table-column prop="jerseyNumber" label="号码" width="70" sortable />
        <el-table-column prop="name" label="姓名" />
        <el-table-column prop="position" label="位置" width="100" />
      </el-table>

      <h3 style="margin-top: 24px;">全部赛程</h3>
      <el-empty v-if="teamMatches.length === 0" description="暂无比赛数据" />
      <MatchCard v-for="m in teamMatches" :key="m.id" :match="m" @detail="goDetail" @teamDetail="goTeam" />
    </template>
    <el-empty v-else description="球队不存在" />
  </div>
</template>

<script setup>
import { ref, watch } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { getTeam, getTeamPlayers, getTeamCoaches, getTeamMatches } from '../api/matches'
import MatchCard from '../components/MatchCard.vue'

const route = useRoute()
const router = useRouter()
const team = ref(null)
const players = ref([])
const coaches = ref([])
const teamMatches = ref([])
const loading = ref(false)

function goBack() { router.push('/') }
function goDetail(id) { router.push(`/matches/${id}`) }
function goTeam(id) { router.push(`/teams/${id}`) }

async function loadData() {
  loading.value = true
  team.value = null
  try {
    const id = route.params.id
    const [teamData, playerData, coachData, matchData] = await Promise.all([
      getTeam(id),
      getTeamPlayers(id),
      getTeamCoaches(id),
      getTeamMatches(id)
    ])
    team.value = teamData
    players.value = playerData || []
    coaches.value = coachData || []
    teamMatches.value = matchData || []
  } catch (e) {
    team.value = null
  } finally {
    loading.value = false
  }
}

watch(() => route.params.id, loadData, { immediate: true })
</script>

<style scoped>
.back-bar { margin-bottom: 16px; }
.loading-wrap { text-align: center; padding: 40px; color: #909399; }
.loading-wrap span { margin-left: 8px; }
.coach-list { margin-bottom: 8px; }
</style>