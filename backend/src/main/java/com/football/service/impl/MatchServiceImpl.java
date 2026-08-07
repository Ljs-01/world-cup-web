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