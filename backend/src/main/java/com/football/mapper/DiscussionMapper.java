package com.football.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.football.entity.Discussion;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Select;

@Mapper
public interface DiscussionMapper extends BaseMapper<Discussion> {
    @Select("SELECT * FROM discussions WHERE match_id = #{matchId}")
    Discussion findByMatchId(Long matchId);
}