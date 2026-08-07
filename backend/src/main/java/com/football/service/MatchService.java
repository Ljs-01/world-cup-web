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