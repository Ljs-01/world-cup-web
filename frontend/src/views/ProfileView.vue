<template>
  <div class="profile">
    <h2>{{ userStore.username }} 的个人中心</h2>
    <el-card class="stats-card">
      <el-statistic title="总积分" :value="totalPoints" />
      <el-statistic title="预测场次" :value="predictions.length" style="margin-top: 16px;" />
    </el-card>
    <h3 style="margin-top: 24px;">预测历史</h3>
    <el-table :data="predictions" stripe>
      <el-table-column prop="matchId" label="比赛ID" width="80" />
      <el-table-column label="预测比分" width="100">
        <template #default="{ row }">{{ row.homeScore }} : {{ row.awayScore }}</template>
      </el-table-column>
      <el-table-column label="实际比分" width="100">
        <template #default="{ row }">{{ row.actualHomeScore ?? '-' }} : {{ row.actualAwayScore ?? '-' }}</template>
      </el-table-column>
      <el-table-column prop="points" label="得分" width="60" />
      <el-table-column label="预测时间" width="180">
        <template #default="{ row }">{{ new Date(row.createdAt).toLocaleString('zh-CN') }}</template>
      </el-table-column>
    </el-table>
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { useUserStore } from '../stores/user'
import { getMyPredictions } from '../api/predictions'

const userStore = useUserStore()
const predictions = ref([])

const totalPoints = computed(() => predictions.value.reduce((sum, p) => sum + (p.points || 0), 0))

onMounted(async () => {
  predictions.value = await getMyPredictions()
})
</script>

<style scoped>
.stats-card { max-width: 400px; display: flex; gap: 40px; }
</style>