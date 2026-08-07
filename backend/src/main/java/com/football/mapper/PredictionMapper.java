package com.football.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.football.entity.Prediction;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Select;
import java.util.List;
import java.util.Map;

@Mapper
public interface PredictionMapper extends BaseMapper<Prediction> {

    @Select("SELECT u.username, SUM(p.points) as total_points, COUNT(p.id) as total_predictions " +
            "FROM predictions p JOIN users u ON p.user_id = u.id " +
            "GROUP BY u.id, u.username " +
            "ORDER BY total_points DESC")
    List<Map<String, Object>> getLeaderboard();
}