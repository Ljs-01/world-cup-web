<template>
  <div class="matches">
    <h2>赛程列表</h2>
    <el-select v-model="filterStage" placeholder="阶段" @change="loadMatches" style="width: 120px; margin-right: 12px;">
      <el-option label="小组赛" value="GROUP" />
      <el-option label="1/16决赛" value="R32" />
      <el-option label="1/8决赛" value="R16" />
      <el-option label="1/4决赛" value="QF" />
      <el-option label="半决赛" value="SF" />
      <el-option label="决赛" value="FINAL" />
    </el-select>
    <el-select v-if="filterStage === 'GROUP'" v-model="filterGroup" placeholder="小组" @change="loadMatches" style="width: 120px;">
      <el-option v-for="g in groups" :key="g" :label="`${g}组`" :value="g" />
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