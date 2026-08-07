import api from './index'
export const submitPrediction = (data) => api.post('/predictions', data)
export const getMyPredictions = () => api.get('/predictions/mine')