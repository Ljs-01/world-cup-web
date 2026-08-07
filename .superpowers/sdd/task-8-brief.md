### Task 8: 鍓嶇API灞傚拰鐢ㄦ埛鐘舵€佺鐞?
**Files:**
- Create: `frontend/src/api/index.js`
- Create: `frontend/src/api/auth.js`
- Create: `frontend/src/api/matches.js`
- Create: `frontend/src/api/predictions.js`
- Create: `frontend/src/api/discussions.js`
- Create: `frontend/src/api/leaderboard.js`
- Create: `frontend/src/stores/user.js`

**Interfaces:**
- Consumes: none
- Produces: Axios瀹炰緥锛孉PI灏佽鍑芥暟锛孭inia鐢ㄦ埛鐘舵€佺鐞?
- [ ] **Step 1: 鍒涘缓 axios 瀹炰緥**

```javascript
// frontend/src/api/index.js
import axios from 'axios'
import { ElMessage } from 'element-plus'

const api = axios.create({
  baseURL: '/api',
  timeout: 10000
})

api.interceptors.request.use(config => {
  const token = localStorage.getItem('token')
  if (token) {
    config.headers.Authorization = `Bearer ${token}`
  }
  return config
})

api.interceptors.response.use(
  response => response.data,
  error => {
    ElMessage.error(error.response?.data?.message || '璇锋眰澶辫触')
    return Promise.reject(error)
  }
)

export default api
```

- [ ] **Step 2: 鍒涘缓鍚?API 妯″潡**

```javascript
// frontend/src/api/auth.js
import api from './index'
export const login = (data) => api.post('/auth/login', data)
export const register = (data) => api.post('/auth/register', data)
```

```javascript
// frontend/src/api/matches.js
import api from './index'
export const getMatches = (params) => api.get('/matches', { params })
export const getMatchDetail = (id) => api.get(`/matches/${id}`)
export const getStandings = (params) => api.get('/standings', { params })
export const getBracket = () => api.get('/bracket')
```

```javascript
// frontend/src/api/predictions.js
import api from './index'
export const submitPrediction = (data) => api.post('/predictions', data)
export const getMyPredictions = () => api.get('/predictions/mine')
```

```javascript
// frontend/src/api/discussions.js
import api from './index'
export const getDiscussion = (matchId) => api.get(`/discussions/${matchId}`)
export const addReply = (matchId, data) => api.post(`/discussions/${matchId}/replies`, data)
```

```javascript
// frontend/src/api/leaderboard.js
import api from './index'
export const getLeaderboard = () => api.get('/leaderboard')
```

- [ ] **Step 3: 鍒涘缓鐢ㄦ埛鐘舵€佺鐞?*

```javascript
// frontend/src/stores/user.js
import { defineStore } from 'pinia'
import { ref } from 'vue'
import { login as loginApi, register as registerApi } from '../api/auth'

export const useUserStore = defineStore('user', () => {
  const token = ref(localStorage.getItem('token') || '')
  const username = ref(localStorage.getItem('username') || '')
  const isLoggedIn = ref(!!token.value)

  async function login(usernameVal, password) {
    const res = await loginApi({ username: usernameVal, password })
    if (res.success) {
      token.value = res.token
      username.value = res.username
      isLoggedIn.value = true
      localStorage.setItem('token', res.token)
      localStorage.setItem('username', res.username)
    }
    return res
  }

  async function register(usernameVal, password) {
    return await registerApi({ username: usernameVal, password })
  }

  function logout() {
    token.value = ''
    username.value = ''
    isLoggedIn.value = false
    localStorage.removeItem('token')
    localStorage.removeItem('username')
  }

  return { token, username, isLoggedIn, login, register, logout }
})
```

- [ ] **Step 4: 鎻愪氦**

```bash
git add frontend/src/api/ frontend/src/stores/
git commit -m "feat: frontend API layer and user store"
```

---


