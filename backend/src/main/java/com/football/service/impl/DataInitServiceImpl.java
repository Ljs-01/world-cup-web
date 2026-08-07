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
                discussion.setTitle(home.getName() + " vs " + away.getName() + " 讨论区");
                discussionMapper.insert(discussion);
            }
        }
    }
}