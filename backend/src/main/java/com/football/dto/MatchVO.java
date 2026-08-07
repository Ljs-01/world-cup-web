package com.football.dto;

import lombok.Data;
import java.time.LocalDateTime;

@Data
public class MatchVO {
    private Long id;
    private Long homeTeamId;
    private String homeTeamName;
    private Long awayTeamId;
    private String awayTeamName;
    private String stage;
    private String groupName;
    private LocalDateTime matchDate;
    private String status;
    private Integer homeScore;
    private Integer awayScore;
    private String winner;
}