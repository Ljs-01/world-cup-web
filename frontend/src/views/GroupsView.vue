<template>
  <div class="groups">
    <h2>小组积分榜</h2>
    <el-tabs v-model="activeGroup" @tab-change="loadStandings">
      <el-tab-pane v-for="g in groups" :key="g" :label="`${g}组`" :name="g" />
    </el-tabs>
    <el-table :data="standings" stripe style="width: 100%">
      <el-table-column type="index" label="排名" width="60" />
      <el-table-column prop="teamName" label="球队" />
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

const router = useRouter()
const groups = ['A','B','C','D','E','F','G','H','I','J','K','L','M','N','O','P']
const activeGroup = ref('A')
const standings = ref([])

async function loadStandings() {
  const res = await getStandings({ group: activeGroup.value })
  standings.value = res
}

function goTeam(id) { router.push(`/teams/${id}`) }

onMounted(loadStandings)
</script>