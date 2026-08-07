import api from './index'
export const getDiscussion = (matchId) => api.get(`/discussions/${matchId}`)
export const addReply = (matchId, data) => api.post(`/discussions/${matchId}/replies`, data)