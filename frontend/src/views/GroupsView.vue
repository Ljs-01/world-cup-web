<template>
  <div class="groups">
    <h2>小组积分榜</h2>
    <el-tabs v-model="activeGroup" @tab-change="loadStandings">
      <el-tab-pane v-for="g in GROUPS" :key="g" :label="`${g}组`" :name="g" />
    </el-tabs>
    <div v-if="loading" class="loading-wrap"><el-icon class="is-loading"><Loading /></el-icon><span>加载中...</span></div>
    <el-table v-else :data="standings" stripe style="width: 100%" empty-text="暂无数据">
      <el-table-column type="index" label="排名" width="60" />
      <el-table-column prop="teamName" label="球队">
        <template #default="{ row }">
          <span class="team-link" @click="goTeam(row.teamId)">{{ row.teamName }}</span>
        </template>
      </el-table-column>
      <el-table-column prop="played" label="场次" width="60" />
      <el-table-column prop="won" label="胜" width="50" />
      <el-table-column prop="drawn" label="平" width="50" />
      <el-table-column prop="lost" label="负" width="50" />
      <el-table-column prop="goalsFor" label="进球" width="60" />
      <el-table-column prop="goalsAgainst" label="失球" width="60" />
      <el-table-column prop="goalDifference" label="净胜" width="60" />
      <el-table-column prop="points" label="积分" width="60" />
      <el-table-column label="操作" width="80">
        <template #default="{ row }">
          <el-button size="small" @click="goTeam(row.teamId)">详情</el-button>
        </template>
      </el-table-column>
    </el-table>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { getStandings } from '../api/matches'
import { GROUPS } from '../constants'

const router = useRouter()
const activeGroup = ref('A')
const standings = ref([])
const loading = ref(false)

async function loadStandings() {
  loading.value = true
  try {
    const res = await getStandings({ group: activeGroup.value })
    standings.value = res || []
  } catch (e) {
    standings.value = []
  } finally {
    loading.value = false
  }
}

function goTeam(id) { window.open(`/teams/${id}`, '_blank') }

onMounted(loadStandings)
</script>

<style scoped>
.loading-wrap { text-align: center; padding: 40px; color: #909399; }
.loading-wrap span { margin-left: 8px; }
.team-link { cursor: pointer; color: #409EFF; }
.team-link:hover { text-decoration: underline; }
</style>