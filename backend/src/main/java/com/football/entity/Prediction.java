package com.football.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;
import java.time.LocalDateTime;

@Data
@TableName("predictions")
public class Prediction {
    @TableId(type = IdType.AUTO)
    private Long id;
    private Long userId;
    private Long matchId;
    private Integer homeScore;
    private Integer awayScore;
    private String predictedResult;
    private Integer points;
    private LocalDateTime createdAt;
}