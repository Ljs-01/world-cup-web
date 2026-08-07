<template>
  <el-menu
    :default-active="activeIndex"
    mode="horizontal"
    :ellipsis="false"
    @select="handleSelect"
  >
    <el-menu-item index="/">
      <el-icon><TrophyBase /></el-icon>
      <span>2026世界杯预测</span>
    </el-menu-item>
    <div class="flex-grow" />
    <el-menu-item index="/matches">赛程</el-menu-item>
    <el-menu-item index="/groups">小组</el-menu-item>
    <el-menu-item index="/bracket">淘汰赛</el-menu-item>
    <el-menu-item index="/leaderboard">排行榜</el-menu-item>
    <template v-if="userStore.isLoggedIn">
      <el-menu-item index="/profile">{{ userStore.username }}</el-menu-item>
      <el-menu-item index="logout" @click="handleLogout">退出</el-menu-item>
    </template>
    <template v-else>
      <el-menu-item index="/login">登录</el-menu-item>
      <el-menu-item index="/register">注册</el-menu-item>
    </template>
  </el-menu>
</template>

<script setup>
import { computed } from 'vue'
import { useRouter, useRoute } from 'vue-router'
import { useUserStore } from '../stores/user'

const router = useRouter()
const route = useRoute()
const userStore = useUserStore()

const activeIndex = computed(() => route.path)

function handleSelect(index) {
  if (index === 'logout') {
    userStore.logout()
    router.push('/')
  } else {
    router.push(index)
  }
}

function handleLogout() {
  userStore.logout()
  router.push('/')
}
</script>

<style scoped>
.flex-grow { flex-grow: 1; }
</style>