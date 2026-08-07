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