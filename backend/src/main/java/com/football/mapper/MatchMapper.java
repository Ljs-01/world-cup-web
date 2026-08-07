package com.football.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.football.entity.Match;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Select;
import java.util.List;

@Mapper
public interface MatchMapper extends BaseMapper<Match> {

    @Select("SELECT m.*, ht.name as home_team_name, at.name as away_team_name " +
            "FROM matches m " +
            "JOIN teams ht ON m.home_team_id = ht.id " +
            "JOIN teams at ON m.away_team_id = at.id " +
            "WHERE m.stage = 'GROUP' AND m.group_name = #{groupName} " +
            "ORDER BY m.match_date")
    List<Match> findByGroup(String groupName);

    @Select("SELECT m.*, ht.name as home_team_name, at.name as away_team_name " +
            "FROM matches m " +
            "JOIN teams ht ON m.home_team_id = ht.id " +
            "JOIN teams at ON m.away_team_id = at.id " +
            "WHERE m.stage = #{stage} " +
            "ORDER BY m.match_date")
    List<Match> findByStage(String stage);
}