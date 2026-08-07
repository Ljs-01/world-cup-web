<template>
  <div class="discussion-section">
    <h3>讨论区</h3>
    <div v-if="!userStore.isLoggedIn" class="login-hint">
      <el-alert title="登录后即可参与讨论" type="info" show-icon :closable="false" />
    </div>
    <div v-else class="reply-input">
      <el-input
        v-model="replyContent"
        type="textarea"
        :rows="3"
        placeholder="发表你的看法..."
      />
      <el-button type="primary" class="reply-btn" @click="handleReply" :loading="sending">
        发表回复
      </el-button>
    </div>
    <div v-if="replies.length === 0" class="no-replies">
      <el-empty description="暂无讨论，来发表第一条评论吧" />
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
      ElMessage.success('回复成功')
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