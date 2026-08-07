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
            result.put("message", "用户不存在");
            return result;
        }

        Discussion discussion = discussionMapper.findByMatchId(matchId);
        if (discussion == null) {
            result.put("success", false);
            result.put("message", "讨论帖不存在");
            return result;
        }

        Reply reply = new Reply();
        reply.setDiscussionId(discussion.getId());
        reply.setUserId(user.getId());
        reply.setContent(content);
        replyMapper.insert(reply);

        result.put("success", true);
        result.put("message", "回复成功");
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
            map.put("username", user != null ? user.getUsername() : "匿名");
            return map;
        }).collect(Collectors.toList());
    }
}