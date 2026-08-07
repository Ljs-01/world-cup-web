package com.football.controller;

import com.football.dto.MatchVO;
import com.football.dto.StandingVO;
import com.football.service.MatchService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api")
public class MatchController {

    private final MatchService matchService;

    public MatchController(MatchService matchService) {
        this.matchService = matchService;
    }

    @GetMapping("/matches")
    public ResponseEntity<List<MatchVO>> getMatches(
            @RequestParam(required = false) String stage,
            @RequestParam(required = false) String group) {
        return ResponseEntity.ok(matchService.getMatches(stage, group));
    }

    @GetMapping("/matches/{id}")
    public ResponseEntity<MatchVO> getMatchDetail(@PathVariable Long id) {
        return ResponseEntity.ok(matchService.getMatchDetail(id));
    }

    @GetMapping("/standings")
    public ResponseEntity<List<StandingVO>> getStandings(
            @RequestParam(required = false) String group) {
        return ResponseEntity.ok(matchService.getStandings(group));
    }

    @GetMapping("/bracket")
    public ResponseEntity<List<MatchVO>> getBracket() {
        return ResponseEntity.ok(matchService.getBracket());
    }
}