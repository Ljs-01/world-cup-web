package com.football.controller;

import com.football.dto.ReplyRequest;
import com.football.entity.Discussion;
import com.football.service.DiscussionService;
import jakarta.validation.Valid;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.Authentication;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.Map;

@RestController
@RequestMapping("/api/discussions")
public class DiscussionController {

    private final DiscussionService discussionService;

    public DiscussionController(DiscussionService discussionService) {
        this.discussionService = discussionService;
    }

    @GetMapping("/{matchId}")
    public ResponseEntity<Map<String, Object>> getDiscussion(@PathVariable Long matchId) {
        Discussion discussion = discussionService.getDiscussionByMatchId(matchId);
        Map<String, Object> result = new HashMap<>();
        if (discussion != null) {
            result.put("discussion", discussion);
            result.put("replies", discussionService.getReplies(discussion.getId()));
        } else {
            result.put("discussion", null);
            result.put("replies", java.util.Collections.emptyList());
        }
        return ResponseEntity.ok(result);
    }

    @PostMapping("/{matchId}/replies")
    public ResponseEntity<Map<String, Object>> addReply(
            @PathVariable Long matchId,
            @Valid @RequestBody ReplyRequest request,
            Authentication authentication) {
        return ResponseEntity.ok(discussionService.addReply(matchId, request.getContent(), authentication.getName()));
    }
}