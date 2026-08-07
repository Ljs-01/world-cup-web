import { createRouter, createWebHistory } from 'vue-router'

const routes = [
  { path: '/', name: 'Home', component: () => import('../views/HomeView.vue') },
  { path: '/matches', name: 'Matches', component: () => import('../views/MatchesView.vue') },
  { path: '/matches/:id', name: 'MatchDetail', component: () => import('../views/MatchDetailView.vue') },
  { path: '/groups', name: 'Groups', component: () => import('../views/GroupsView.vue') },
  { path: '/bracket', name: 'Bracket', component: () => import('../views/BracketView.vue') },
  { path: '/teams/:id', name: 'TeamDetail', component: () => import('../views/TeamDetailView.vue') },
  { path: '/leaderboard', name: 'Leaderboard', component: () => import('../views/LeaderboardView.vue') },
  { path: '/login', name: 'Login', component: () => import('../views/LoginView.vue') },
  { path: '/register', name: 'Register', component: () => import('../views/RegisterView.vue') },
  { path: '/profile', name: 'Profile', component: () => import('../views/ProfileView.vue') }
]

const router = createRouter({
  history: createWebHistory(),
  routes
})

export default router