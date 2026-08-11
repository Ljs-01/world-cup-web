<template>
  <el-dialog v-model="visible" title="比分预测" width="400px" @close="$emit('close')">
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
      <el-alert v-if="submitResult" :title="submitResult" :type="submitResult.includes('成功') ? 'success' : 'error'" show-icon class="result-alert" />
    </div>
    <template #footer>
      <el-button @click="visible = false">取消</el-button>
      <el-button type="primary" @click="handleSubmit" :loading="loading">提交预测</el-button>
    </template>
  </el-dialog>
</template>

<script setup>
import { ref, watch } from 'vue'
import { useRouter } from 'vue-router'
import { submitPrediction } from '../api/predictions'
import { useUserStore } from '../stores/user'

const props = defineProps({
  modelValue: Boolean,
  match: { type: Object, default: () => ({}) }
})

const emit = defineEmits(['update:modelValue', 'close', 'submitted'])
const router = useRouter()
const userStore = useUserStore()

const visible = ref(props.modelValue)
watch(() => props.modelValue, (v) => {
  visible.value = v
  if (v) {
    homeScore.value = 0
    awayScore.value = 0
    submitResult.value = ''
  }
})
watch(visible, (v) => { emit('update:modelValue', v) })
const homeScore = ref(0)
const awayScore = ref(0)
const loading = ref(false)
const submitResult = ref('')

async function handleSubmit() {
  if (!userStore.isLoggedIn) {
    submitResult.value = '请先登录后再预测'
    return
  }
  loading.value = true
  try {
    const res = await submitPrediction({
      matchId: props.match.id,
      homeScore: homeScore.value,
      awayScore: awayScore.value
    })
    if (res.success) {
      submitResult.value = `预测成功！获得 ${res.points ?? 0} 分`
      emit('submitted')
    } else {
      submitResult.value = res.message
    }
  } catch (e) {
    submitResult.value = '提交失败，请先登录'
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