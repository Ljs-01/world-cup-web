package com.football.service;

import com.football.dto.MatchVO;
import com.football.dto.StandingVO;
import com.football.entity.Coach;
import com.football.entity.Player;
import com.football.entity.Team;
import java.util.List;
import java.util.Map;

public interface MatchService {
    Map<String, Object> getMatches(String stage, String group, int page, int size);
    MatchVO getMatchDetail(Long id);
    List<StandingVO> getStandings(String group);
    List<MatchVO> getBracket();
    List<String> getGroups();
    Team getTeamById(Long id);
    List<Player> getTeamPlayers(Long teamId);
    List<Coach> getTeamCoaches(Long teamId);
    List<MatchVO> getTeamMatches(Long teamId);
}