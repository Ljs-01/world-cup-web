package com.football.dto;

import lombok.Data;

@Data
public class LeaderboardVO {
    private String username;
    private Integer totalPoints;
    private Integer totalPredictions;
}