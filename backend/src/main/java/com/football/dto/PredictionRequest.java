package com.football.dto;

import lombok.Data;

@Data
public class PredictionRequest {
    private Long matchId;
    private Integer homeScore;
    private Integer awayScore;
}