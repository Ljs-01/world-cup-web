import api from './index'
export const getMatches = (params) => api.get('/matches', { params })
export const getMatchDetail = (id) => api.get(`/matches/${id}`)
export const getStandings = (params) => api.get('/standings', { params })
export const getBracket = () => api.get('/bracket')