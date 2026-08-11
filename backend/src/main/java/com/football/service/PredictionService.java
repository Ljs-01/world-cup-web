package com.football.service;

import com.football.dto.LeaderboardVO;
import com.football.dto.PredictionRequest;
import java.util.List;
import java.util.Map;

public interface PredictionService {
    Map<String, Object> submitPrediction(PredictionRequest request, String username);
    List<Map<String, Object>> getMyPredictions(String username);
    Map<String, Object> getLeaderboard(int page, int size);
}