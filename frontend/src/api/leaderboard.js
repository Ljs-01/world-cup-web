import api from './index'
export const getLeaderboard = (params) => api.get('/leaderboard', { params })