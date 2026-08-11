<template>
  <div class="leaderboard">
    <h2>预测排行榜</h2>
    <div v-if="loading" class="loading-wrap"><el-icon class="is-loading"><Loading /></el-icon><span>加载中...</span></div>
    <template v-else>
      <el-table :data="leaderboard" stripe style="width: 100%" empty-text="暂无排行数据，快去预测吧！">
        <el-table-column type="index" label="排名" width="60" :index="indexMethod" />
        <el-table-column prop="username" label="用户" />
        <el-table-column prop="totalPredictions" label="预测场次" width="120" />
        <el-table-column prop="totalPoints" label="总积分" width="120">
          <template #default="{ row }">
            <el-tag type="warning">{{ row.totalPoints }} 分</el-tag>
          </template>
        </el-table-column>
      </el-table>
      <el-pagination
        v-if="total > pageSize"
        v-model:current-page="currentPage"
        :page-size="pageSize"
        :total="total"
        layout="prev, pager, next"
        @current-change="loadLeaderboard"
        style="margin-top: 16px; justify-content: center;"
      />
    </template>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { getLeaderboard } from '../api/leaderboard'

const leaderboard = ref([])
const loading = ref(false)
const currentPage = ref(1)
const pageSize = ref(20)
const total = ref(0)

function indexMethod(index) {
  return (currentPage.value - 1) * pageSize.value + index + 1
}

async function loadLeaderboard() {
  loading.value = true
  try {
    const res = await getLeaderboard({ page: currentPage.value, size: pageSize.value })
    leaderboard.value = res.list || []
    total.value = res.total || 0
  } catch (e) {
    leaderboard.value = []
  } finally {
    loading.value = false
  }
}

onMounted(loadLeaderboard)
</script>

<style scoped>
.loading-wrap { text-align: center; padding: 40px; color: #909399; }
.loading-wrap span { margin-left: 8px; }
</style>