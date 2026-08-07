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
        List<Match> matches = matchMapper.selectList(wrapper);
        Map<Long, Team> teamMap = loadAllTeams();
        return matches.stream()
                .map(m -> toMatchVO(m, teamMap))
                .collect(Collectors.toList());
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
                        .thenComparingInt(StandingVO::getGoalsFor).reversed())
                .collect(Collectors.toList());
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
}