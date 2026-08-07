package com.football.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;
import java.time.LocalDateTime;

@Data
@TableName("discussions")
public class Discussion {
    @TableId(type = IdType.AUTO)
    private Long id;
    private Long matchId;
    private String title;
    private LocalDateTime createdAt;
}