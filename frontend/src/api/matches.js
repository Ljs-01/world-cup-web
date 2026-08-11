import api from './index'
export const getMatches = (params) => api.get('/matches', { params })
export const getMatchDetail = (id) => api.get(`/matches/${id}`)
export const getStandings = (params) => api.get('/standings', { params })
export const getBracket = () => api.get('/bracket')
export const getTeam = (id) => api.get(`/teams/${id}`)
export const getTeamPlayers = (id) => api.get(`/teams/${id}/players`)
export const getTeamCoaches = (id) => api.get(`/teams/${id}/coaches`)
export const getTeamMatches = (id) => api.get(`/teams/${id}/matches`)