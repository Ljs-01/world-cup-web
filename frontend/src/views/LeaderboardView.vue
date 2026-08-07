<template>
  <div class="leaderboard">
    <h2>预测排行榜</h2>
    <el-table :data="leaderboard" stripe style="width: 100%">
      <el-table-column type="index" label="排名" width="60" />
      <el-table-column prop="username" label="用户" />
      <el-table-column prop="totalPredictions" label="预测场次" width="120" />
      <el-table-column prop="totalPoints" label="总积分" width="120" />
    </el-table>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { getLeaderboard } from '../api/leaderboard'

const leaderboard = ref([])

onMounted(async () => {
  const res = await getLeaderboard()
  leaderboard.value = res
})
</script>