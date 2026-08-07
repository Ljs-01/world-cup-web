package com.football.controller;

import com.football.dto.LeaderboardVO;
import com.football.service.PredictionService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api")
public class LeaderboardController {

    private final PredictionService predictionService;

    public LeaderboardController(PredictionService predictionService) {
        this.predictionService = predictionService;
    }

    @GetMapping("/leaderboard")
    public ResponseEntity<List<LeaderboardVO>> getLeaderboard() {
        return ResponseEntity.ok(predictionService.getLeaderboard());
    }
}