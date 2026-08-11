package com.football.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.football.dto.LeaderboardVO;
import com.football.dto.PredictionRequest;
import com.football.entity.Match;
import com.football.entity.Prediction;
import com.football.entity.User;
import com.football.mapper.MatchMapper;
import com.football.mapper.PredictionMapper;
import com.football.mapper.UserMapper;
import com.football.service.PredictionService;
import org.springframework.stereotype.Service;

import java.util.*;
import java.util.stream.Collectors;

@Service
public class PredictionServiceImpl implements PredictionService {

    private final PredictionMapper predictionMapper;
    private final MatchMapper matchMapper;
    private final UserMapper userMapper;

    public PredictionServiceImpl(PredictionMapper predictionMapper,
                                  MatchMapper matchMapper, UserMapper userMapper) {
        this.predictionMapper = predictionMapper;
        this.matchMapper = matchMapper;
        this.userMapper = userMapper;
    }

    @Override
    public Map<String, Object> submitPrediction(PredictionRequest request, String username) {
        Map<String, Object> result = new HashMap<>();
        User user = userMapper.findByUsername(username);
        if (user == null) {
            result.put("success", false);
            result.put("message", "用户不存在");
            return result;
        }

        Prediction existing = predictionMapper.selectOne(
                new LambdaQueryWrapper<Prediction>()
                        .eq(Prediction::getUserId, user.getId())
                        .eq(Prediction::getMatchId, request.getMatchId()));
        if (existing != null) {
            result.put("success", false);
            result.put("message", "您已对该比赛进行过预测");
            return result;
        }

        Prediction prediction = new Prediction();
        prediction.setUserId(user.getId());
        prediction.setMatchId(request.getMatchId());
        prediction.setHomeScore(request.getHomeScore());
        prediction.setAwayScore(request.getAwayScore());

        if (request.getHomeScore() > request.getAwayScore()) {
            prediction.setPredictedResult("HOME_WIN");
        } else if (request.getHomeScore() < request.getAwayScore()) {
            prediction.setPredictedResult("AWAY_WIN");
        } else {
            prediction.setPredictedResult("DRAW");
        }

        Match match = matchMapper.selectById(request.getMatchId());
        int points = 0;
        if (match != null && match.getHomeScore() != null && match.getAwayScore() != null) {
            if (match.getHomeScore() > match.getAwayScore() && "HOME_WIN".equals(prediction.getPredictedResult())) {
                points += 1;
            } else if (match.getHomeScore() < match.getAwayScore() && "AWAY_WIN".equals(prediction.getPredictedResult())) {
                points += 1;
            } else if (Objects.equals(match.getHomeScore(), match.getAwayScore()) && "DRAW".equals(prediction.getPredictedResult())) {
                points += 1;
            }
            if (Objects.equals(match.getHomeScore(), prediction.getHomeScore())
                    && Objects.equals(match.getAwayScore(), prediction.getAwayScore())) {
                points += 3;
            }
        }
        prediction.setPoints(points);

        predictionMapper.insert(prediction);
        result.put("success", true);
        result.put("points", prediction.getPoints());
        result.put("message", "预测提交成功");
        return result;
    }

    @Override
    public List<Map<String, Object>> getMyPredictions(String username) {
        User user = userMapper.findByUsername(username);
        if (user == null) return Collections.emptyList();

        List<Prediction> predictions = predictionMapper.selectList(
                new LambdaQueryWrapper<Prediction>()
                        .eq(Prediction::getUserId, user.getId())
                        .orderByDesc(Prediction::getCreatedAt));

        Set<Long> matchIds = predictions.stream()
                .map(Prediction::getMatchId)
                .collect(Collectors.toSet());
        final Map<Long, Match> matchMap = matchIds.isEmpty() ? Collections.emptyMap() :
                matchMapper.selectBatchIds(matchIds).stream()
                        .collect(Collectors.toMap(Match::getId, m -> m));

        return predictions.stream().map(p -> {
            Map<String, Object> map = new HashMap<>();
            map.put("id", p.getId());
            map.put("matchId", p.getMatchId());
            map.put("homeScore", p.getHomeScore());
            map.put("awayScore", p.getAwayScore());
            map.put("predictedResult", p.getPredictedResult());
            map.put("points", p.getPoints());
            map.put("createdAt", p.getCreatedAt());

            Match match = matchMap.get(p.getMatchId());
            if (match != null) {
                map.put("actualHomeScore", match.getHomeScore());
                map.put("actualAwayScore", match.getAwayScore());
                map.put("matchDate", match.getMatchDate());
                map.put("stage", match.getStage());
            }
            return map;
        }).collect(Collectors.toList());
    }

    @Override
    public Map<String, Object> getLeaderboard(int page, int size) {
        List<Map<String, Object>> allRows = predictionMapper.getLeaderboard();
        int total = allRows.size();
        int fromIndex = (page - 1) * size;
        int toIndex = Math.min(fromIndex + size, total);

        List<LeaderboardVO> list;
        if (fromIndex >= total) {
            list = Collections.emptyList();
        } else {
            list = allRows.subList(fromIndex, toIndex).stream().map(row -> {
                LeaderboardVO vo = new LeaderboardVO();
                vo.setUsername((String) row.get("username"));
                vo.setTotalPoints(((Number) row.get("total_points")).intValue());
                vo.setTotalPredictions(((Number) row.get("total_predictions")).intValue());
                return vo;
            }).collect(Collectors.toList());
        }

        Map<String, Object> result = new HashMap<>();
        result.put("list", list);
        result.put("total", total);
        result.put("page", page);
        result.put("size", size);
        return result;
    }
}