package com.football.dto;

import jakarta.validation.constraints.Max;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotNull;
import lombok.Data;

@Data
public class PredictionRequest {
    @NotNull(message = "比赛ID不能为空")
    private Long matchId;

    @NotNull(message = "主队比分不能为空")
    @Min(value = 0, message = "比分不能小于0")
    @Max(value = 20, message = "比分不能大于20")
    private Integer homeScore;

    @NotNull(message = "客队比分不能为空")
    @Min(value = 0, message = "比分不能小于0")
    @Max(value = 20, message = "比分不能大于20")
    private Integer awayScore;
}