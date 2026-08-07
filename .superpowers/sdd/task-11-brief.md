### Task 11: 鍓嶇椤甸潰锛堟瘮璧涜鎯呫€佹窐姹拌禌瀵归樀鍥俱€佺悆闃熻鎯呫€佷釜浜轰腑蹇冿級

**Files:**
- Create: `frontend/src/views/MatchDetailView.vue`
- Create: `frontend/src/views/BracketView.vue`
- Create: `frontend/src/views/TeamDetailView.vue`
- Create: `frontend/src/views/ProfileView.vue`

**Interfaces:**
- Consumes: Components from Task 9, API from Task 8
- Produces: 4 detail/profile views

- [ ] **Step 1: 鍒涘缓 MatchDetailView**

```vue
<template>
  <div class="match-detail" v-if="match">
    <h2>{{ match.homeTeamName }} vs {{ match.awayTeamName }}</h2>
    <el-descriptions :column="2" border>
      <el-descriptions-item label="闃舵">{{ stageText }}</el-descriptions-item>
      <el-descriptions-item label="鏃堕棿">{{ formattedDate }}</el-descriptions-item>
      <el-descriptions-item label="鐘舵€?>
        <el-tag :type="statusType">{{ statusText }}</el-tag>
      </el-descriptions-item>
      <el-descriptions-item label="姣斿垎">
        <template v-if="match.status === 'FINISHED'">
          <strong>{{ match.homeScore }} : {{ match.awayScore }}</strong>
        </template>
        <template v-else>鏈紑濮?/template>
      </el-descriptions-item>
    </el-descriptions>
    <el-button v-if="match.status === 'FINISHED'" type="primary" @click="showPredict = true" style="margin-top: 16px">
      棰勬祴姣斿垎
    </el-button>
    <PredictionForm
      v-model="showPredict"
      :match="match"
      @close="showPredict = false"
      @submitted="showPredict = false"
    />
    <DiscussionSection :matchId="match.id" />
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { useRoute } from 'vue-router'
import { getMatchDetail } from '../api/matches'
import PredictionForm from '../components/PredictionForm.vue'
import DiscussionSection from '../components/DiscussionSection.vue'

const route = useRoute()
const match = ref(null)
const showPredict = ref(false)

const statusType = computed(() => {
  const map = { FINISHED: 'success', SCHEDULED: 'info', LIVE: 'danger' }
  return map[match.value?.status] || 'info'
})
const statusText = computed(() => {
  const map = { FINISHED: '宸茬粨鏉?, SCHEDULED: '鏈紑濮?, LIVE: '杩涜涓? }
  return map[match.value?.status] || match.value?.status
})
const stageText = computed(() => {
  const map = { GROUP: '灏忕粍璧?, R32: '1/16鍐宠禌', R16: '1/8鍐宠禌', QF: '1/4鍐宠禌', SF: '鍗婂喅璧?, FINAL: '鍐宠禌' }
  return map[match.value?.stage] || match.value?.stage
})
const formattedDate = computed(() => {
  if (!match.value?.matchDate) return ''
  return new Date(match.value.matchDate).toLocaleString('zh-CN')
})

onMounted(async () => {
  match.value = await getMatchDetail(route.params.id)
})
</script>
```

- [ ] **Step 2: 鍒涘缓 BracketView**

```vue
<template>
  <div class="bracket">
    <h2>娣樻卑璧涘闃靛浘</h2>
    <div v-for="stage in stages" :key="stage.key" class="stage-section">
      <h3>{{ stage.label }}</h3>
      <div class="bracket-matches">
        <div v-for="m in getMatchesByStage(stage.key)" :key="m.id" class="bracket-match">
          <span :class="{ winner: m.winner === 'HOME_TEAM' }">{{ m.homeTeamName }}</span>
          <span class="score" v-if="m.homeScore != null">{{ m.homeScore }} : {{ m.awayScore }}</span>
          <span class="score" v-else>vs</span>
          <span :class="{ winner: m.winner === 'AWAY_TEAM' }">{{ m.awayTeamName }}</span>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { getBracket } from '../api/matches'

const stages = [
  { key: 'R32', label: '1/16鍐宠禌' },
  { key: 'R16', label: '1/8鍐宠禌' },
  { key: 'QF', label: '1/4鍐宠禌' },
  { key: 'SF', label: '鍗婂喅璧? },
  { key: 'FINAL', label: '鍐宠禌' }
]

const matches = ref([])

function getMatchesByStage(stage) {
  return matches.value.filter(m => m.stage === stage)
}

onMounted(async () => {
  matches.value = await getBracket()
})
</script>

<style scoped>
.stage-section { margin-bottom: 24px; }
.stage-section h3 { margin-bottom: 12px; color: #409EFF; }
.bracket-matches { display: flex; flex-wrap: wrap; gap: 12px; }
.bracket-match { display: flex; align-items: center; gap: 12px; padding: 8px 16px; background: #fff; border-radius: 6px; border: 1px solid #ebeef5; }
.bracket-match span { font-size: 14px; }
.score { font-weight: bold; color: #409EFF; }
.winner { font-weight: bold; color: #f56c6c; }
</style>
```

- [ ] **Step 3: 鍒涘缓 TeamDetailView**

```vue
<template>
  <div class="team-detail" v-if="team">
    <h2>{{ team.name }}</h2>
    <el-descriptions :column="2" border>
      <el-descriptions-item label="FIFA浠ｇ爜">{{ team.fifaCode }}</el-descriptions-item>
      <el-descriptions-item label="灏忕粍">{{ team.groupName }}缁?/el-descriptions-item>
    </el-descriptions>
    <h3 style="margin-top: 24px;">杩戞湡姣旇禌</h3>
    <div v-if="teamMatches.length === 0">
      <el-empty description="鏆傛棤鏁版嵁" />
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
```

- [ ] **Step 4: 鍒涘缓 ProfileView**

```vue
<template>
  <div class="profile">
    <h2>{{ userStore.username }} 鐨勪釜浜轰腑蹇?/h2>
    <el-card class="stats-card">
      <el-statistic title="鎬荤Н鍒? :value="totalPoints" />
      <el-statistic title="棰勬祴鍦烘" :value="predictions.length" style="margin-top: 16px;" />
    </el-card>
    <h3 style="margin-top: 24px;">棰勬祴鍘嗗彶</h3>
    <el-table :data="predictions" stripe>
      <el-table-column prop="matchId" label="姣旇禌ID" width="80" />
      <el-table-column label="棰勬祴姣斿垎" width="100">
        <template #default="{ row }">{{ row.homeScore }} : {{ row.awayScore }}</template>
      </el-table-column>
      <el-table-column label="瀹為檯姣斿垎" width="100">
        <template #default="{ row }">{{ row.actualHomeScore ?? '-' }} : {{ row.actualAwayScore ?? '-' }}</template>
      </el-table-column>
      <el-table-column prop="points" label="寰楀垎" width="60" />
      <el-table-column label="棰勬祴鏃堕棿" width="180">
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
```

- [ ] **Step 5: 鎻愪氦**

```bash
git add frontend/src/views/MatchDetailView.vue frontend/src/views/BracketView.vue frontend/src/views/TeamDetailView.vue frontend/src/views/ProfileView.vue
git commit -m "feat: frontend views - match detail, bracket, team detail, profile"
```

---


