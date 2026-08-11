package com.football.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

@Data
@TableName("players")
public class Player {
    @TableId(type = IdType.AUTO)
    private Long id;
    private Long teamId;
    private String name;
    private String position;
    private Integer jerseyNumber;
}