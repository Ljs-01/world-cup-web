package com.football.controller;

import com.football.dto.PredictionRequest;
import com.football.service.PredictionService;
import jakarta.validation.Valid;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.Authentication;
import org.springframework.web.bind.annotation.*;

import java.util.Map;

@RestController
@RequestMapping("/api")
public class PredictionController {

    private final PredictionService predictionService;

    public PredictionController(PredictionService predictionService) {
        this.predictionService = predictionService;
    }

    @PostMapping("/predictions")
    public ResponseEntity<Map<String, Object>> submitPrediction(
            @Valid @RequestBody PredictionRequest request,
            Authentication authentication) {
        String username = authentication.getName();
        return ResponseEntity.ok(predictionService.submitPrediction(request, username));
    }

    @GetMapping("/predictions/mine")
    public ResponseEntity<?> getMyPredictions(Authentication authentication) {
        return ResponseEntity.ok(predictionService.getMyPredictions(authentication.getName()));
    }
}