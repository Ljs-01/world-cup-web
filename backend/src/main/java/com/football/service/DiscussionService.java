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