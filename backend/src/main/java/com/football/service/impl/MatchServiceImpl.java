package com.football.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.football.dto.MatchVO;
import com.football.dto.StandingVO;
import com.football.entity.Coach;
import com.football.entity.Match;
import com.football.entity.Player;
import com.football.entity.Team;
import com.football.mapper.CoachMapper;
import com.football.mapper.MatchMapper;
import com.football.mapper.PlayerMapper;
import com.football.mapper.TeamMapper;
import com.football.service.MatchService;
import org.springframework.stereotype.Service;

import java.util.*;
import java.util.stream.Collectors;

@Service
public class MatchServiceImpl implements MatchService {

    private final MatchMapper matchMapper;
    private final TeamMapper teamMapper;
    private final PlayerMapper playerMapper;
    private final CoachMapper coachMapper;

    public MatchServiceImpl(MatchMapper matchMapper, TeamMapper teamMapper,
                            PlayerMapper playerMapper, CoachMapper coachMapper) {
        this.matchMapper = matchMapper;
        this.teamMapper = teamMapper;
        this.playerMapper = playerMapper;
        this.coachMapper = coachMapper;
    }

    @Override
    public Map<String, Object> getMatches(String stage, String group, int page, int size) {
        LambdaQueryWrapper<Match> wrapper = new LambdaQueryWrapper<>();
        if (stage != null && !stage.isEmpty()) {
            wrapper.eq(Match::getStage, stage);
        }
        if (group != null && !group.isEmpty()) {
            wrapper.eq(Match::getGroupName, group);
        }
        wrapper.orderByAsc(Match::getMatchDate);
        List<Match> allMatches = matchMapper.selectList(wrapper);
        int total = allMatches.size();
        int fromIndex = (page - 1) * size;
        int toIndex = Math.min(fromIndex + size, total);

        List<Match> pageMatches = fromIndex >= total ? Collections.emptyList() : allMatches.subList(fromIndex, toIndex);
        Map<Long, Team> teamMap = loadAllTeams();
        List<MatchVO> list = pageMatches.stream()
                .map(m -> toMatchVO(m, teamMap))
                .collect(Collectors.toList());

        Map<String, Object> result = new HashMap<>();
        result.put("list", list);
        result.put("total", total);
        result.put("page", page);
        result.put("size", size);
        return result;
    }

    @Override
    public MatchVO getMatchDetail(Long id) {
        Match match = matchMapper.selectById(id);
        if (match == null) return null;
        Map<Long, Team> teamMap = loadAllTeams();
        return toMatchVO(match, teamMap);
    }

    @Override
    public List<String> getGroups() {
        return teamMapper.selectList(null).stream()
                .map(Team::getGroupName)
                .distinct()
                .sorted()
                .collect(Collectors.toList());
    }

    @Override
    public Team getTeamById(Long id) {
        return teamMapper.selectById(id);
    }

    @Override
    public List<StandingVO> getStandings(String group) {
        List<Team> teams = teamMapper.selectList(
                new LambdaQueryWrapper<Team>().eq(Team::getGroupName, group));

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
                        .thenComparingInt(StandingVO::getGoalsFor).reversed()
                        .thenComparing((a, b) -> compareHeadToHead(a, b, matches)))
                .collect(Collectors.toList());
    }

    private int compareHeadToHead(StandingVO a, StandingVO b, List<Match> matches) {
        int h2hPointsA = 0, h2hPointsB = 0;
        int h2hGdA = 0, h2hGdB = 0;
        int h2hGfA = 0, h2hGfB = 0;

        for (Match match : matches) {
            if (match.getHomeScore() == null || match.getAwayScore() == null) continue;
            boolean aIsHome = match.getHomeTeamId().equals(a.getTeamId());
            boolean aIsAway = match.getAwayTeamId().equals(a.getTeamId());
            boolean bIsHome = match.getHomeTeamId().equals(b.getTeamId());
            boolean bIsAway = match.getAwayTeamId().equals(b.getTeamId());

            if (!((aIsHome || aIsAway) && (bIsHome || bIsAway))) continue;

            int scoreA = aIsHome ? match.getHomeScore() : match.getAwayScore();
            int scoreB = bIsHome ? match.getHomeScore() : match.getAwayScore();

            h2hGfA += scoreA;
            h2hGfB += scoreB;
            h2hGdA += scoreA - scoreB;
            h2hGdB += scoreB - scoreA;

            if (scoreA > scoreB) { h2hPointsA += 3; }
            else if (scoreA < scoreB) { h2hPointsB += 3; }
            else { h2hPointsA += 1; h2hPointsB += 1; }
        }

        if (h2hPointsA != h2hPointsB) return Integer.compare(h2hPointsB, h2hPointsA);
        if (h2hGdA != h2hGdB) return Integer.compare(h2hGdB, h2hGdA);
        if (h2hGfA != h2hGfB) return Integer.compare(h2hGfB, h2hGfA);
        return 0;
    }

    @Override
    public List<MatchVO> getBracket() {
        List<String> knockoutStages = Arrays.asList("R32", "R16", "QF", "SF", "3RD", "FINAL");
        LambdaQueryWrapper<Match> wrapper = new LambdaQueryWrapper<>();
        wrapper.in(Match::getStage, knockoutStages).orderByAsc(Match::getMatchDate);
        Map<Long, Team> teamMap = loadAllTeams();
        return matchMapper.selectList(wrapper).stream()
                .map(m -> toMatchVO(m, teamMap))
                .collect(Collectors.toList());
    }

    private Map<Long, Team> loadAllTeams() {
        return teamMapper.selectList(null).stream()
                .collect(Collectors.toMap(Team::getId, t -> t));
    }

    private MatchVO toMatchVO(Match match, Map<Long, Team> teamMap) {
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

        Team homeTeam = teamMap.get(match.getHomeTeamId());
        Team awayTeam = teamMap.get(match.getAwayTeamId());
        if (homeTeam != null) vo.setHomeTeamName(homeTeam.getName());
        if (awayTeam != null) vo.setAwayTeamName(awayTeam.getName());

        return vo;
    }

    @Override
    public List<Player> getTeamPlayers(Long teamId) {
        return playerMapper.selectList(
                new LambdaQueryWrapper<Player>()
                        .eq(Player::getTeamId, teamId)
                        .orderByAsc(Player::getJerseyNumber));
    }

    @Override
    public List<Coach> getTeamCoaches(Long teamId) {
        return coachMapper.selectList(
                new LambdaQueryWrapper<Coach>().eq(Coach::getTeamId, teamId));
    }

    @Override
    public List<MatchVO> getTeamMatches(Long teamId) {
        LambdaQueryWrapper<Match> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(Match::getHomeTeamId, teamId)
                .or()
                .eq(Match::getAwayTeamId, teamId);
        wrapper.orderByAsc(Match::getMatchDate);
        Map<Long, Team> teamMap = loadAllTeams();
        return matchMapper.selectList(wrapper).stream()
                .map(m -> toMatchVO(m, teamMap))
                .collect(Collectors.toList());
    }
}