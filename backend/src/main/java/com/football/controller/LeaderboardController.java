package com.football.controller;

import com.football.dto.LeaderboardVO;
import com.football.service.PredictionService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api")
public class LeaderboardController {

    private final PredictionService predictionService;

    public LeaderboardController(PredictionService predictionService) {
        this.predictionService = predictionService;
    }

    @GetMapping("/leaderboard")
    public ResponseEntity<Map<String, Object>> getLeaderboard(
            @RequestParam(defaultValue = "1") int page,
            @RequestParam(defaultValue = "20") int size) {
        return ResponseEntity.ok(predictionService.getLeaderboard(page, size));
    }
}