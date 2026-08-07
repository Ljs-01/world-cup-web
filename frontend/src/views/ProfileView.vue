<template>
  <div class="profile">
    <h2>{{ userStore.username }} 的个人中心</h2>
    <el-card class="stats-card">
      <el-statistic title="总积分" :value="totalPoints" />
      <el-statistic title="预测场次" :value="predictions.length" />
      <el-statistic title="准确率" :value="accuracy" />
    </el-card>
    <h3 style="margin-top: 24px;">预测历史</h3>
    <div v-if="loading" class="loading-wrap"><el-icon class="is-loading"><Loading /></el-icon><span>加载中...</span></div>
    <el-table v-else :data="predictions" stripe empty-text="暂无预测记录">
      <el-table-column label="预测比分" width="100">
        <template #default="{ row }">{{ row.homeScore }} : {{ row.awayScore }}</template>
      </el-table-column>
      <el-table-column label="实际比分" width="100">
        <template #default="{ row }">{{ row.actualHomeScore ?? '-' }} : {{ row.actualAwayScore ?? '-' }}</template>
      </el-table-column>
      <el-table-column label="得分" width="80">
        <template #default="{ row }">
          <el-tag :type="(row.points || 0) > 0 ? 'success' : 'info'" size="small">{{ row.points || 0 }}分</el-tag>
        </template>
      </el-table-column>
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
const loading = ref(false)

const totalPoints = computed(() => predictions.value.reduce((sum, p) => sum + (p.points || 0), 0))
const accuracy = computed(() => {
  if (predictions.value.length === 0) return '0%'
  const correct = predictions.value.filter(p => (p.points || 0) > 0).length
  return Math.round((correct / predictions.value.length) * 100) + '%'
})

onMounted(async () => {
  loading.value = true
  try {
    predictions.value = await getMyPredictions() || []
  } catch (e) {
    predictions.value = []
  } finally {
    loading.value = false
  }
})
</script>

<style scoped>
.stats-card { max-width: 500px; display: flex; gap: 40px; }
.loading-wrap { text-align: center; padding: 40px; color: #909399; }
.loading-wrap span { margin-left: 8px; }
</style>