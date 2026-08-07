package com.football.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;
import java.time.LocalDateTime;

@Data
@TableName("matches")
public class Match {
    @TableId(type = IdType.AUTO)
    private Long id;
    private Long homeTeamId;
    private Long awayTeamId;
    private String stage;
    private String groupName;
    private LocalDateTime matchDate;
    private String status;
    private Integer homeScore;
    private Integer awayScore;
    private String winner;
}