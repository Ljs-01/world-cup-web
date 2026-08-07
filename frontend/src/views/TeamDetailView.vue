<template>
  <div class="team-detail" v-if="team">
    <h2>{{ team.name }}</h2>
    <el-descriptions :column="2" border>
      <el-descriptions-item label="FIFA代码">{{ team.fifaCode }}</el-descriptions-item>
      <el-descriptions-item label="小组">{{ team.groupName }}组</el-descriptions-item>
    </el-descriptions>
    <h3 style="margin-top: 24px;">近期比赛</h3>
    <div v-if="teamMatches.length === 0">
      <el-empty description="暂无数据" />
    </div>
    <MatchCard v-for="m in teamMatches" :key="m.id" :match="m" @detail="goDetail" />
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { getMatches } from '../api/matches'
import MatchCard from '../components/MatchCard.vue'

const route = useRoute()
const router = useRouter()
const team = ref(null)
const teamMatches = ref([])

function goDetail(id) { router.push(`/matches/${id}`) }

onMounted(async () => {
  const allMatches = await getMatches({})
  teamMatches.value = allMatches.filter(m =>
    m.homeTeamId == route.params.id || m.awayTeamId == route.params.id
  )
  if (teamMatches.value.length > 0) {
    const m = teamMatches.value[0]
    team.value = m.homeTeamId == route.params.id
      ? { id: m.homeTeamId, name: m.homeTeamName, groupName: m.groupName }
      : { id: m.awayTeamId, name: m.awayTeamName, groupName: m.groupName }
  }
})
</script>