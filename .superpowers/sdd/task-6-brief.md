### Task 6: 鍚庣涓氬姟鏈嶅姟灞?
**Files:**
- Create: `backend/src/main/java/com/football/service/UserService.java`
- Create: `backend/src/main/java/com/football/service/impl/UserServiceImpl.java`
- Create: `backend/src/main/java/com/football/service/MatchService.java`
- Create: `backend/src/main/java/com/football/service/impl/MatchServiceImpl.java`
- Create: `backend/src/main/java/com/football/service/PredictionService.java`
- Create: `backend/src/main/java/com/football/service/impl/PredictionServiceImpl.java`
- Create: `backend/src/main/java/com/football/service/DiscussionService.java`
- Create: `backend/src/main/java/com/football/service/impl/DiscussionServiceImpl.java`
- Create: `backend/src/main/java/com/football/service/DataInitService.java`
- Create: `backend/src/main/java/com/football/service/impl/DataInitServiceImpl.java`

**Interfaces:**
- Consumes: Mappers from Task 3, DTOs from Task 4, Utils from Task 4
- Produces: Complete business logic for all features

- [ ] **Step 1: 鍒涘缓 UserService锛堟敞鍐?鐧诲綍锛?*

```java
package com.football.service;

import com.football.dto.LoginRequest;
import com.football.dto.RegisterRequest;
import java.util.Map;

public interface UserService {
    Map<String, Object> register(RegisterRequest request);
    Map<String, Object> login(LoginRequest request);
}
```

```java
package com.football.service.impl;

import com.football.dto.LoginRequest;
import com.football.dto.RegisterRequest;
import com.football.entity.User;
import com.football.mapper.UserMapper;
import com.football.service.UserService;
import com.football.util.JwtUtil;
import com.football.util.PasswordUtil;
import org.springframework.stereotype.Service;

import java.util.HashMap;
import java.util.Map;

@Service
public class UserServiceImpl implements UserService {

    private final UserMapper userMapper;
    private final JwtUtil jwtUtil;
    private final PasswordUtil passwordUtil;

    public UserServiceImpl(UserMapper userMapper, JwtUtil jwtUtil, PasswordUtil passwordUtil) {
        this.userMapper = userMapper;
        this.jwtUtil = jwtUtil;
        this.passwordUtil = passwordUtil;
    }

    @Override
    public Map<String, Object> register(RegisterRequest request) {
        Map<String, Object> result = new HashMap<>();
        User existing = userMapper.findByUsername(request.getUsername());
        if (existing != null) {
            result.put("success", false);
            result.put("message", "鐢ㄦ埛鍚嶅凡瀛樺湪");
            return result;
        }
        User user = new User();
        user.setUsername(request.getUsername());
        user.setPassword(passwordUtil.encode(request.getPassword()));
        userMapper.insert(user);
        result.put("success", true);
        result.put("message", "娉ㄥ唽鎴愬姛");
        return result;
    }

    @Override
    public Map<String, Object> login(LoginRequest request) {
        Map<String, Object> result = new HashMap<>();
        User user = userMapper.findByUsername(request.getUsername());
        if (user == null || !passwordUtil.matches(request.getPassword(), user.getPassword())) {
            result.put("success", false);
            result.put("message", "鐢ㄦ埛鍚嶆垨瀵嗙爜閿欒");
            return result;
        }
        String token = jwtUtil.generateToken(user.getUsername());
        result.put("success", true);
        result.put("token", token);
        result.put("username", user.getUsername());
        return result;
    }
}
```

- [ ] **Step 2: 鍒涘缓 MatchService锛堣禌浜嬫煡璇?绉垎姒?瀵归樀鍥撅級**

```java
package com.football.service;

import com.football.dto.MatchVO;
import com.football.dto.StandingVO;
import java.util.List;

public interface MatchService {
    List<MatchVO> getMatches(String stage, String group);
    MatchVO getMatchDetail(Long id);
    List<StandingVO> getStandings(String group);
    List<MatchVO> getBracket();
}
```

```java
package com.football.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.football.dto.MatchVO;
import com.football.dto.StandingVO;
import com.football.entity.Match;
import com.football.entity.Team;
import com.football.mapper.MatchMapper;
import com.football.mapper.TeamMapper;
import com.football.service.MatchService;
import org.springframework.stereotype.Service;

import java.util.*;
import java.util.stream.Collectors;

@Service
public class MatchServiceImpl implements MatchService {

    private final MatchMapper matchMapper;
    private final TeamMapper teamMapper;

    public MatchServiceImpl(MatchMapper matchMapper, TeamMapper teamMapper) {
        this.matchMapper = matchMapper;
        this.teamMapper = teamMapper;
    }

    @Override
    public List<MatchVO> getMatches(String stage, String group) {
        LambdaQueryWrapper<Match> wrapper = new LambdaQueryWrapper<>();
        if (stage != null && !stage.isEmpty()) {
            wrapper.eq(Match::getStage, stage);
        }
        if (group != null && !group.isEmpty()) {
            wrapper.eq(Match::getGroupName, group);
        }
        wrapper.orderByAsc(Match::getMatchDate);
        return matchMapper.selectList(wrapper).stream()
                .map(this::toMatchVO)
                .collect(Collectors.toList());
    }

    @Override
    public MatchVO getMatchDetail(Long id) {
        Match match = matchMapper.selectById(id);
        return match != null ? toMatchVO(match) : null;
    }

    @Override
    public List<StandingVO> getStandings(String group) {
        List<Team> teams = teamMapper.selectList(
                new LambdaQueryWrapper<Team>().eq(Team::getGroupName, group));
        Map<Long, Team> teamMap = teams.stream()
                .collect(Collectors.toMap(Team::getId, t -> t));

        List<Match> matches = matchMapper.selectList(
                new LambdaQueryWrapper<Match>()
                        .eq(Match::getGroupName, group)
                        .eq(Match::getStage, "GROUP"));

        Map<Long, StandingVO> standings = new HashMap<>();
        for (Team team : teams) {
            StandingVO s = new StandingVO();
            s.setTeamId(team.getId());
            s.setTeamName(team.getName());
            s.setGroupName(team.getGroupName());
            s.setPlayed(0); s.setWon(0); s.setDrawn(0); s.setLost(0);
            s.setGoalsFor(0); s.setGoalsAgainst(0); s.setGoalDifference(0);
            s.setPoints(0);
            standings.put(team.getId(), s);
        }

        for (Match match : matches) {
            if (match.getHomeScore() == null || match.getAwayScore() == null) continue;
            StandingVO home = standings.get(match.getHomeTeamId());
            StandingVO away = standings.get(match.getAwayTeamId());
            if (home == null || away == null) continue;

            home.setPlayed(home.getPlayed() + 1);
            away.setPlayed(away.getPlayed() + 1);
            home.setGoalsFor(home.getGoalsFor() + match.getHomeScore());
            home.setGoalsAgainst(home.getGoalsAgainst() + match.getAwayScore());
            away.setGoalsFor(away.getGoalsFor() + match.getAwayScore());
            away.setGoalsAgainst(away.getGoalsAgainst() + match.getHomeScore());

            if (match.getHomeScore() > match.getAwayScore()) {
                home.setWon(home.getWon() + 1);
                home.setPoints(home.getPoints() + 3);
                away.setLost(away.getLost() + 1);
            } else if (match.getHomeScore() < match.getAwayScore()) {
                away.setWon(away.getWon() + 1);
                away.setPoints(away.getPoints() + 3);
                home.setLost(home.getLost() + 1);
            } else {
                home.setDrawn(home.getDrawn() + 1);
                away.setDrawn(away.getDrawn() + 1);
                home.setPoints(home.getPoints() + 1);
                away.setPoints(away.getPoints() + 1);
            }
        }

        for (StandingVO s : standings.values()) {
            s.setGoalDifference(s.getGoalsFor() - s.getGoalsAgainst());
        }

        return standings.values().stream()
                .sorted(Comparator.comparingInt(StandingVO::getPoints).reversed()
                        .thenComparingInt(StandingVO::getGoalDifference).reversed()
                        .thenComparingInt(StandingVO::getGoalsFor).reversed())
                .collect(Collectors.toList());
    }

    @Override
    public List<MatchVO> getBracket() {
        List<String> knockoutStages = Arrays.asList("R32", "R16", "QF", "SF", "FINAL");
        LambdaQueryWrapper<Match> wrapper = new LambdaQueryWrapper<>();
        wrapper.in(Match::getStage, knockoutStages).orderByAsc(Match::getMatchDate);
        return matchMapper.selectList(wrapper).stream()
                .map(this::toMatchVO)
                .collect(Collectors.toList());
    }

    private MatchVO toMatchVO(Match match) {
        MatchVO vo = new MatchVO();
        vo.setId(match.getId());
        vo.setHomeTeamId(match.getHomeTeamId());
        vo.setAwayTeamId(match.getAwayTeamId());
        vo.setStage(match.getStage());
        vo.setGroupName(match.getGroupName());
        vo.setMatchDate(match.getMatchDate());
        vo.setStatus(match.getStatus());
        vo.setHomeScore(match.getHomeScore());
        vo.setAwayScore(match.getAwayScore());
        vo.setWinner(match.getWinner());

        Team homeTeam = teamMapper.selectById(match.getHomeTeamId());
        Team awayTeam = teamMapper.selectById(match.getAwayTeamId());
        if (homeTeam != null) vo.setHomeTeamName(homeTeam.getName());
        if (awayTeam != null) vo.setAwayTeamName(awayTeam.getName());

        return vo;
    }
}
```

- [ ] **Step 3: 鍒涘缓 PredictionService锛堥娴?璁″垎+鎺掕姒滐級**

```java
package com.football.service;

import com.football.dto.LeaderboardVO;
import com.football.dto.PredictionRequest;
import java.util.List;
import java.util.Map;

public interface PredictionService {
    Map<String, Object> submitPrediction(PredictionRequest request, String username);
    List<Map<String, Object>> getMyPredictions(String username);
    List<LeaderboardVO> getLeaderboard();
}
```

```java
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
            result.put("message", "鐢ㄦ埛涓嶅瓨鍦?);
            return result;
        }

        Prediction existing = predictionMapper.selectOne(
                new LambdaQueryWrapper<Prediction>()
                        .eq(Prediction::getUserId, user.getId())
                        .eq(Prediction::getMatchId, request.getMatchId()));
        if (existing != null) {
            result.put("success", false);
            result.put("message", "鎮ㄥ凡瀵硅姣旇禌杩涜杩囬娴?);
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
        if (match != null && match.getHomeScore() != null && match.getAwayScore() != null) {
            int points = 0;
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
            prediction.setPoints(points);
        }

        predictionMapper.insert(prediction);
        result.put("success", true);
        result.put("points", prediction.getPoints());
        result.put("message", "棰勬祴鎻愪氦鎴愬姛");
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

        return predictions.stream().map(p -> {
            Map<String, Object> map = new HashMap<>();
            map.put("id", p.getId());
            map.put("matchId", p.getMatchId());
            map.put("homeScore", p.getHomeScore());
            map.put("awayScore", p.getAwayScore());
            map.put("predictedResult", p.getPredictedResult());
            map.put("points", p.getPoints());
            map.put("createdAt", p.getCreatedAt());

            Match match = matchMapper.selectById(p.getMatchId());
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
    public List<LeaderboardVO> getLeaderboard() {
        List<Map<String, Object>> rows = predictionMapper.getLeaderboard();
        return rows.stream().map(row -> {
            LeaderboardVO vo = new LeaderboardVO();
            vo.setUsername((String) row.get("username"));
            vo.setTotalPoints(((Number) row.get("total_points")).intValue());
            vo.setTotalPredictions(((Number) row.get("total_predictions")).intValue());
            return vo;
        }).collect(Collectors.toList());
    }
}
```

- [ ] **Step 4: 鍒涘缓 DiscussionService**

```java
package com.football.service;

import com.football.entity.Discussion;
import com.football.entity.Reply;
import java.util.List;
import java.util.Map;

public interface DiscussionService {
    Discussion getDiscussionByMatchId(Long matchId);
    Map<String, Object> addReply(Long matchId, String content, String username);
    List<Map<String, Object>> getReplies(Long discussionId);
}
```

```java
package com.football.service.impl;

import com.football.entity.Discussion;
import com.football.entity.Reply;
import com.football.entity.User;
import com.football.mapper.DiscussionMapper;
import com.football.mapper.ReplyMapper;
import com.football.mapper.UserMapper;
import com.football.service.DiscussionService;
import org.springframework.stereotype.Service;

import java.util.*;
import java.util.stream.Collectors;

@Service
public class DiscussionServiceImpl implements DiscussionService {

    private final DiscussionMapper discussionMapper;
    private final ReplyMapper replyMapper;
    private final UserMapper userMapper;

    public DiscussionServiceImpl(DiscussionMapper discussionMapper,
                                  ReplyMapper replyMapper, UserMapper userMapper) {
        this.discussionMapper = discussionMapper;
        this.replyMapper = replyMapper;
        this.userMapper = userMapper;
    }

    @Override
    public Discussion getDiscussionByMatchId(Long matchId) {
        return discussionMapper.findByMatchId(matchId);
    }

    @Override
    public Map<String, Object> addReply(Long matchId, String content, String username) {
        Map<String, Object> result = new HashMap<>();
        User user = userMapper.findByUsername(username);
        if (user == null) {
            result.put("success", false);
            result.put("message", "鐢ㄦ埛涓嶅瓨鍦?);
            return result;
        }

        Discussion discussion = discussionMapper.findByMatchId(matchId);
        if (discussion == null) {
            result.put("success", false);
            result.put("message", "璁ㄨ甯栦笉瀛樺湪");
            return result;
        }

        Reply reply = new Reply();
        reply.setDiscussionId(discussion.getId());
        reply.setUserId(user.getId());
        reply.setContent(content);
        replyMapper.insert(reply);

        result.put("success", true);
        result.put("message", "鍥炲鎴愬姛");
        return result;
    }

    @Override
    public List<Map<String, Object>> getReplies(Long discussionId) {
        return replyMapper.findByDiscussionId(discussionId).stream().map(reply -> {
            Map<String, Object> map = new HashMap<>();
            map.put("id", reply.getId());
            map.put("content", reply.getContent());
            map.put("createdAt", reply.getCreatedAt());
            User user = userMapper.selectById(reply.getUserId());
            map.put("username", user != null ? user.getUsername() : "鍖垮悕");
            return map;
        }).collect(Collectors.toList());
    }
}
```

- [ ] **Step 5: 鍒涘缓 DataInitService锛堝惎鍔ㄦ椂鍒濆鍖栬璁哄笘锛?*

```java
package com.football.service;

public interface DataInitService {
    void initDiscussions();
}
```

```java
package com.football.service.impl;

import com.football.entity.Discussion;
import com.football.entity.Match;
import com.football.entity.Team;
import com.football.mapper.DiscussionMapper;
import com.football.mapper.MatchMapper;
import com.football.mapper.TeamMapper;
import com.football.service.DataInitService;
import jakarta.annotation.PostConstruct;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
public class DataInitServiceImpl implements DataInitService {

    private final MatchMapper matchMapper;
    private final TeamMapper teamMapper;
    private final DiscussionMapper discussionMapper;

    public DataInitServiceImpl(MatchMapper matchMapper, TeamMapper teamMapper,
                                DiscussionMapper discussionMapper) {
        this.matchMapper = matchMapper;
        this.teamMapper = teamMapper;
        this.discussionMapper = discussionMapper;
    }

    @Override
    @PostConstruct
    @Transactional
    public void initDiscussions() {
        List<Match> matches = matchMapper.selectList(null);
        for (Match match : matches) {
            Discussion existing = discussionMapper.findByMatchId(match.getId());
            if (existing == null) {
                Team home = teamMapper.selectById(match.getHomeTeamId());
                Team away = teamMapper.selectById(match.getAwayTeamId());
                Discussion discussion = new Discussion();
                discussion.setMatchId(match.getId());
                discussion.setTitle(home.getName() + " vs " + away.getName() + " 璁ㄨ鍖?);
                discussionMapper.insert(discussion);
            }
        }
    }
}
```

- [ ] **Step 6: 鎻愪氦**

```bash
git add backend/src/main/java/com/football/service/
git commit -m "feat: business service layer - match, prediction, discussion, user, data init"
```

---


