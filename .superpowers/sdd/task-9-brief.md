### Task 9: 鍓嶇缁勪欢锛圢avBar + MatchCard + PredictionForm + DiscussionSection锛?
**Files:**
- Create: `frontend/src/components/NavBar.vue`
- Create: `frontend/src/components/MatchCard.vue`
- Create: `frontend/src/components/PredictionForm.vue`
- Create: `frontend/src/components/DiscussionSection.vue`

**Interfaces:**
- Consumes: `useUserStore` from Task 8, API modules from Task 8
- Produces: Reusable Vue components

- [ ] **Step 1: 鍒涘缓 NavBar**

```vue
<template>
  <el-menu
    :default-active="activeIndex"
    mode="horizontal"
    :ellipsis="false"
    @select="handleSelect"
  >
    <el-menu-item index="/">
      <el-icon><TrophyBase /></el-icon>
      <span>2026涓栫晫鏉娴?/span>
    </el-menu-item>
    <div class="flex-grow" />
    <el-menu-item index="/matches">璧涚▼</el-menu-item>
    <el-menu-item index="/groups">灏忕粍</el-menu-item>
    <el-menu-item index="/bracket">娣樻卑璧?/el-menu-item>
    <el-menu-item index="/leaderboard">鎺掕姒?/el-menu-item>
    <template v-if="userStore.isLoggedIn">
      <el-menu-item index="/profile">{{ userStore.username }}</el-menu-item>
      <el-menu-item index="logout" @click="handleLogout">閫€鍑?/el-menu-item>
    </template>
    <template v-else>
      <el-menu-item index="/login">鐧诲綍</el-menu-item>
      <el-menu-item index="/register">娉ㄥ唽</el-menu-item>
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
</script>

<style scoped>
.flex-grow { flex-grow: 1; }
</style>
```

- [ ] **Step 2: 鍒涘缓 MatchCard**

```vue
<template>
  <el-card class="match-card" shadow="hover">
    <div class="match-header">
      <el-tag :type="statusType" size="small">{{ statusText }}</el-tag>
      <span class="match-date">{{ formattedDate }}</span>
    </div>
    <div class="match-body">
      <div class="team home">
        <span class="team-name">{{ match.homeTeamName }}</span>
      </div>
      <div class="score">
        <template v-if="match.status === 'FINISHED'">
          <span class="score-num">{{ match.homeScore }}</span>
          <span class="score-divider">:</span>
          <span class="score-num">{{ match.awayScore }}</span>
        </template>
        <template v-else>
          <span class="vs">VS</span>
        </template>
      </div>
      <div class="team away">
        <span class="team-name">{{ match.awayTeamName }}</span>
      </div>
    </div>
    <div class="match-footer">
      <el-button size="small" @click="$emit('detail', match.id)">璇︽儏</el-button>
      <el-button v-if="match.status === 'FINISHED'" size="small" type="success" @click="$emit('predict', match.id)">棰勬祴</el-button>
    </div>
  </el-card>
</template>

<script setup>
import { computed } from 'vue'

const props = defineProps({
  match: { type: Object, required: true }
})

defineEmits(['detail', 'predict'])

const statusType = computed(() => {
  const map = { FINISHED: 'success', SCHEDULED: 'info', LIVE: 'danger' }
  return map[props.match.status] || 'info'
})

const statusText = computed(() => {
  const map = { FINISHED: '宸茬粨鏉?, SCHEDULED: '鏈紑濮?, LIVE: '杩涜涓? }
  return map[props.match.status] || props.match.status
})

const formattedDate = computed(() => {
  if (!props.match.matchDate) return ''
  return new Date(props.match.matchDate).toLocaleString('zh-CN', {
    month: '2-digit', day: '2-digit', hour: '2-digit', minute: '2-digit'
  })
})
</script>

<style scoped>
.match-card { margin-bottom: 12px; }
.match-header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 12px; }
.match-date { color: #909399; font-size: 13px; }
.match-body { display: flex; align-items: center; justify-content: space-between; }
.team { flex: 1; text-align: center; }
.team-name { font-size: 16px; font-weight: 600; }
.score { flex: 0 0 120px; text-align: center; }
.score-num { font-size: 28px; font-weight: bold; color: #303133; }
.score-divider { margin: 0 8px; font-size: 24px; color: #909399; }
.vs { font-size: 24px; font-weight: bold; color: #409EFF; }
.match-footer { text-align: center; margin-top: 12px; }
</style>
```

- [ ] **Step 3: 鍒涘缓 PredictionForm**

```vue
<template>
  <el-dialog v-model="visible" title="姣斿垎棰勬祴" width="400px" @close="$emit('close')">
    <div class="prediction-form">
      <div class="teams-row">
        <span class="team-label">{{ match.homeTeamName }}</span>
        <span class="vs-text">VS</span>
        <span class="team-label">{{ match.awayTeamName }}</span>
      </div>
      <div class="score-inputs">
        <el-input-number v-model="homeScore" :min="0" :max="20" size="large" />
        <span class="colon">:</span>
        <el-input-number v-model="awayScore" :min="0" :max="20" size="large" />
      </div>
      <el-alert v-if="submitResult" :title="submitResult" :type="submitResult.includes('鎴愬姛') ? 'success' : 'error'" show-icon class="result-alert" />
    </div>
    <template #footer>
      <el-button @click="visible = false">鍙栨秷</el-button>
      <el-button type="primary" @click="handleSubmit" :loading="loading">鎻愪氦棰勬祴</el-button>
    </template>
  </el-dialog>
</template>

<script setup>
import { ref } from 'vue'
import { submitPrediction } from '../api/predictions'
import { ElMessage } from 'element-plus'

const props = defineProps({
  modelValue: Boolean,
  match: { type: Object, default: () => ({}) }
})

const emit = defineEmits(['update:modelValue', 'close', 'submitted'])

const visible = ref(props.modelValue)
const homeScore = ref(0)
const awayScore = ref(0)
const loading = ref(false)
const submitResult = ref('')

async function handleSubmit() {
  loading.value = true
  try {
    const res = await submitPrediction({
      matchId: props.match.id,
      homeScore: homeScore.value,
      awayScore: awayScore.value
    })
    if (res.success) {
      submitResult.value = `棰勬祴鎴愬姛锛佽幏寰?${res.points} 鍒哷
      emit('submitted')
    } else {
      submitResult.value = res.message
    }
  } catch (e) {
    submitResult.value = '鎻愪氦澶辫触'
  } finally {
    loading.value = false
  }
}
</script>

<style scoped>
.teams-row { text-align: center; margin-bottom: 20px; }
.team-label { font-size: 18px; font-weight: 600; }
.vs-text { margin: 0 16px; color: #409EFF; font-weight: bold; }
.score-inputs { display: flex; justify-content: center; align-items: center; gap: 12px; }
.colon { font-size: 24px; font-weight: bold; }
.result-alert { margin-top: 16px; }
</style>
```

- [ ] **Step 4: 鍒涘缓 DiscussionSection**

```vue
<template>
  <div class="discussion-section">
    <h3>璁ㄨ鍖?/h3>
    <div v-if="!userStore.isLoggedIn" class="login-hint">
      <el-alert title="鐧诲綍鍚庡嵆鍙弬涓庤璁? type="info" show-icon :closable="false" />
    </div>
    <div v-else class="reply-input">
      <el-input
        v-model="replyContent"
        type="textarea"
        :rows="3"
        placeholder="鍙戣〃浣犵殑鐪嬫硶..."
      />
      <el-button type="primary" class="reply-btn" @click="handleReply" :loading="sending">
        鍙戣〃鍥炲
      </el-button>
    </div>
    <div v-if="replies.length === 0" class="no-replies">
      <el-empty description="鏆傛棤璁ㄨ锛屾潵鍙戣〃绗竴鏉¤瘎璁哄惂" />
    </div>
    <div v-for="reply in replies" :key="reply.id" class="reply-item">
      <div class="reply-header">
        <span class="reply-user">{{ reply.username }}</span>
        <span class="reply-time">{{ formatTime(reply.createdAt) }}</span>
      </div>
      <div class="reply-content">{{ reply.content }}</div>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { getDiscussion, addReply } from '../api/discussions'
import { useUserStore } from '../stores/user'
import { ElMessage } from 'element-plus'

const props = defineProps({
  matchId: { type: Number, required: true }
})

const userStore = useUserStore()
const replies = ref([])
const replyContent = ref('')
const sending = ref(false)

async function loadReplies() {
  try {
    const res = await getDiscussion(props.matchId)
    replies.value = res.replies || []
  } catch (e) {}
}

async function handleReply() {
  if (!replyContent.value.trim()) return
  sending.value = true
  try {
    const res = await addReply(props.matchId, { content: replyContent.value })
    if (res.success) {
      replyContent.value = ''
      ElMessage.success('鍥炲鎴愬姛')
      await loadReplies()
    }
  } catch (e) {}
  sending.value = false
}

function formatTime(time) {
  if (!time) return ''
  return new Date(time).toLocaleString('zh-CN')
}

onMounted(loadReplies)
</script>

<style scoped>
.discussion-section { margin-top: 24px; }
.reply-input { margin: 16px 0; }
.reply-btn { margin-top: 8px; }
.reply-item { padding: 12px 0; border-bottom: 1px solid #ebeef5; }
.reply-header { display: flex; justify-content: space-between; margin-bottom: 8px; }
.reply-user { font-weight: 600; color: #409EFF; }
.reply-time { font-size: 12px; color: #909399; }
.reply-content { line-height: 1.6; }
.login-hint { margin: 16px 0; }
.no-replies { margin: 24px 0; }
</style>
```

- [ ] **Step 5: 鎻愪氦**

```bash
git add frontend/src/components/
git commit -m "feat: frontend components - NavBar, MatchCard, PredictionForm, DiscussionSection"
```

---


