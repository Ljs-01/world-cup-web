### Task 10: 鍓嶇椤甸潰锛堥椤点€佽禌绋嬨€佸皬缁勩€佹帓琛屾锛?
**Files:**
- Create: `frontend/src/views/HomeView.vue`
- Create: `frontend/src/views/MatchesView.vue`
- Create: `frontend/src/views/GroupsView.vue`
- Create: `frontend/src/views/LeaderboardView.vue`

**Interfaces:**
- Consumes: Components from Task 9, API from Task 8
- Produces: 4 main page views

- [ ] **Step 1: 鍒涘缓 HomeView**

```vue
<template>
  <div class="home">
    <h2>2026涓栫晫鏉?路 璧涗簨鎬昏</h2>
    <el-tabs v-model="activeTab" @tab-change="loadMatches">
      <el-tab-pane v-for="group in groups" :key="group" :label="`${group}缁刞" :name="group" />
    </el-tabs>
    <MatchCard
      v-for="match in matches"
      :key="match.id"
      :match="match"
      @detail="goDetail"
      @predict="openPredict"
    />
    <PredictionForm
      v-model="showPredict"
      :match="selectedMatch"
      @close="showPredict = false"
      @submitted="showPredict = false"
    />
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { getMatches } from '../api/matches'
import MatchCard from '../components/MatchCard.vue'
import PredictionForm from '../components/PredictionForm.vue'

const router = useRouter()
const groups = ['A','B','C','D','E','F','G','H','I','J','K','L','M','N','O','P']
const activeTab = ref('A')
const matches = ref([])
const showPredict = ref(false)
const selectedMatch = ref({})

async function loadMatches() {
  const res = await getMatches({ stage: 'GROUP', group: activeTab.value })
  matches.value = res
}

function goDetail(id) { router.push(`/matches/${id}`) }
function openPredict(id) {
  selectedMatch.value = matches.value.find(m => m.id === id) || {}
  showPredict.value = true
}

onMounted(loadMatches)
</script>

<style scoped>
.home h2 { margin-bottom: 16px; }
</style>
```

- [ ] **Step 2: 鍒涘缓 MatchesView**

```vue
<template>
  <div class="matches">
    <h2>璧涚▼鍒楄〃</h2>
    <el-select v-model="filterStage" placeholder="闃舵" @change="loadMatches" style="width: 120px; margin-right: 12px;">
      <el-option label="灏忕粍璧? value="GROUP" />
      <el-option label="1/16鍐宠禌" value="R32" />
      <el-option label="1/8鍐宠禌" value="R16" />
      <el-option label="1/4鍐宠禌" value="QF" />
      <el-option label="鍗婂喅璧? value="SF" />
      <el-option label="鍐宠禌" value="FINAL" />
    </el-select>
    <el-select v-if="filterStage === 'GROUP'" v-model="filterGroup" placeholder="灏忕粍" @change="loadMatches" style="width: 120px;">
      <el-option v-for="g in groups" :key="g" :label="`${g}缁刞" :value="g" />
    </el-select>
    <MatchCard
      v-for="match in matches"
      :key="match.id"
      :match="match"
      @detail="goDetail"
      @predict="openPredict"
    />
    <PredictionForm
      v-model="showPredict"
      :match="selectedMatch"
      @close="showPredict = false"
      @submitted="showPredict = false"
    />
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { getMatches } from '../api/matches'
import MatchCard from '../components/MatchCard.vue'
import PredictionForm from '../components/PredictionForm.vue'

const router = useRouter()
const groups = ['A','B','C','D','E','F','G','H','I','J','K','L','M','N','O','P']
const filterStage = ref('GROUP')
const filterGroup = ref('A')
const matches = ref([])
const showPredict = ref(false)
const selectedMatch = ref({})

async function loadMatches() {
  const params = { stage: filterStage.value }
  if (filterStage.value === 'GROUP') params.group = filterGroup.value
  const res = await getMatches(params)
  matches.value = res
}

function goDetail(id) { router.push(`/matches/${id}`) }
function openPredict(id) {
  selectedMatch.value = matches.value.find(m => m.id === id) || {}
  showPredict.value = true
}

onMounted(loadMatches)
</script>
```

- [ ] **Step 3: 鍒涘缓 GroupsView**

```vue
<template>
  <div class="groups">
    <h2>灏忕粍绉垎姒?/h2>
    <el-tabs v-model="activeGroup" @tab-change="loadStandings">
      <el-tab-pane v-for="g in groups" :key="g" :label="`${g}缁刞" :name="g" />
    </el-tabs>
    <el-table :data="standings" stripe style="width: 100%">
      <el-table-column type="index" label="鎺掑悕" width="60" />
      <el-table-column prop="teamName" label="鐞冮槦" />
      <el-table-column prop="played" label="鍦烘" width="60" />
      <el-table-column prop="won" label="鑳? width="50" />
      <el-table-column prop="drawn" label="骞? width="50" />
      <el-table-column prop="lost" label="璐? width="50" />
      <el-table-column prop="goalsFor" label="杩涚悆" width="60" />
      <el-table-column prop="goalsAgainst" label="澶辩悆" width="60" />
      <el-table-column prop="goalDifference" label="鍑€鑳? width="60" />
      <el-table-column prop="points" label="绉垎" width="60" />
      <el-table-column label="鎿嶄綔" width="80">
        <template #default="{ row }">
          <el-button size="small" @click="goTeam(row.teamId)">璇︽儏</el-button>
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
```

- [ ] **Step 4: 鍒涘缓 LeaderboardView**

```vue
<template>
  <div class="leaderboard">
    <h2>棰勬祴鎺掕姒?/h2>
    <el-table :data="leaderboard" stripe style="width: 100%">
      <el-table-column type="index" label="鎺掑悕" width="60" />
      <el-table-column prop="username" label="鐢ㄦ埛" />
      <el-table-column prop="totalPredictions" label="棰勬祴鍦烘" width="120" />
      <el-table-column prop="totalPoints" label="鎬荤Н鍒? width="120" />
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
```

- [ ] **Step 5: 鎻愪氦**

```bash
git add frontend/src/views/HomeView.vue frontend/src/views/MatchesView.vue frontend/src/views/GroupsView.vue frontend/src/views/LeaderboardView.vue
git commit -m "feat: frontend views - home, matches, groups, leaderboard"
```

---


