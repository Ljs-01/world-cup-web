### Task 12: 鐧诲綍娉ㄥ唽椤甸潰

**Files:**
- Create: `frontend/src/views/LoginView.vue`
- Create: `frontend/src/views/RegisterView.vue`

**Interfaces:**
- Consumes: `useUserStore` from Task 8
- Produces: Login and register pages

- [ ] **Step 1: 鍒涘缓 LoginView**

```vue
<template>
  <div class="auth-page">
    <el-card class="auth-card">
      <h2>鐧诲綍</h2>
      <el-form :model="form" label-width="0">
        <el-form-item>
          <el-input v-model="form.username" placeholder="鐢ㄦ埛鍚? prefix-icon="User" />
        </el-form-item>
        <el-form-item>
          <el-input v-model="form.password" type="password" placeholder="瀵嗙爜" prefix-icon="Lock" show-password />
        </el-form-item>
        <el-form-item>
          <el-button type="primary" :loading="loading" @click="handleLogin" style="width: 100%">鐧诲綍</el-button>
        </el-form-item>
      </el-form>
      <p class="link-text">杩樻病鏈夎处鍙凤紵<router-link to="/register">绔嬪嵆娉ㄥ唽</router-link></p>
    </el-card>
  </div>
</template>

<script setup>
import { ref } from 'vue'
import { useRouter } from 'vue-router'
import { useUserStore } from '../stores/user'
import { ElMessage } from 'element-plus'

const router = useRouter()
const userStore = useUserStore()
const form = ref({ username: '', password: '' })
const loading = ref(false)

async function handleLogin() {
  if (!form.value.username || !form.value.password) {
    ElMessage.warning('璇峰～鍐欑敤鎴峰悕鍜屽瘑鐮?)
    return
  }
  loading.value = true
  try {
    const res = await userStore.login(form.value.username, form.value.password)
    if (res.success) {
      ElMessage.success('鐧诲綍鎴愬姛')
      router.push('/')
    } else {
      ElMessage.error(res.message)
    }
  } catch (e) {}
  loading.value = false
}
</script>

<style scoped>
.auth-page { display: flex; justify-content: center; padding-top: 60px; }
.auth-card { width: 400px; }
.auth-card h2 { text-align: center; margin-bottom: 24px; }
.link-text { text-align: center; margin-top: 16px; }
</style>
```

- [ ] **Step 2: 鍒涘缓 RegisterView**

```vue
<template>
  <div class="auth-page">
    <el-card class="auth-card">
      <h2>娉ㄥ唽</h2>
      <el-form :model="form" label-width="0">
        <el-form-item>
          <el-input v-model="form.username" placeholder="鐢ㄦ埛鍚? prefix-icon="User" />
        </el-form-item>
        <el-form-item>
          <el-input v-model="form.password" type="password" placeholder="瀵嗙爜" prefix-icon="Lock" show-password />
        </el-form-item>
        <el-form-item>
          <el-input v-model="form.confirmPassword" type="password" placeholder="纭瀵嗙爜" prefix-icon="Lock" show-password />
        </el-form-item>
        <el-form-item>
          <el-button type="primary" :loading="loading" @click="handleRegister" style="width: 100%">娉ㄥ唽</el-button>
        </el-form-item>
      </el-form>
      <p class="link-text">宸叉湁璐﹀彿锛?router-link to="/login">绔嬪嵆鐧诲綍</router-link></p>
    </el-card>
  </div>
</template>

<script setup>
import { ref } from 'vue'
import { useRouter } from 'vue-router'
import { useUserStore } from '../stores/user'
import { ElMessage } from 'element-plus'

const router = useRouter()
const userStore = useUserStore()
const form = ref({ username: '', password: '', confirmPassword: '' })
const loading = ref(false)

async function handleRegister() {
  if (!form.value.username || !form.value.password) {
    ElMessage.warning('璇峰～鍐欑敤鎴峰悕鍜屽瘑鐮?)
    return
  }
  if (form.value.password !== form.value.confirmPassword) {
    ElMessage.warning('涓ゆ瀵嗙爜涓嶄竴鑷?)
    return
  }
  loading.value = true
  try {
    const res = await userStore.register(form.value.username, form.value.password)
    if (res.success) {
      ElMessage.success('娉ㄥ唽鎴愬姛锛岃鐧诲綍')
      router.push('/login')
    } else {
      ElMessage.error(res.message)
    }
  } catch (e) {}
  loading.value = false
}
</script>

<style scoped>
.auth-page { display: flex; justify-content: center; padding-top: 60px; }
.auth-card { width: 400px; }
.auth-card h2 { text-align: center; margin-bottom: 24px; }
.link-text { text-align: center; margin-top: 16px; }
</style>
```

- [ ] **Step 3: 鎻愪氦**

```bash
git add frontend/src/views/LoginView.vue frontend/src/views/RegisterView.vue
git commit -m "feat: login and register pages"
```

---


