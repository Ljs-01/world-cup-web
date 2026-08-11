package com.football.controller;

import com.football.dto.MatchVO;
import com.football.dto.StandingVO;
import com.football.entity.Coach;
import com.football.entity.Player;
import com.football.entity.Team;
import com.football.service.MatchService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api")
public class MatchController {

    private final MatchService matchService;

    public MatchController(MatchService matchService) {
        this.matchService = matchService;
    }

    @GetMapping("/matches")
    public ResponseEntity<Map<String, Object>> getMatches(
            @RequestParam(required = false) String stage,
            @RequestParam(required = false) String group,
            @RequestParam(defaultValue = "1") int page,
            @RequestParam(defaultValue = "100") int size) {
        return ResponseEntity.ok(matchService.getMatches(stage, group, page, size));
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

    @GetMapping("/groups")
    public ResponseEntity<List<String>> getGroups() {
        return ResponseEntity.ok(matchService.getGroups());
    }

    @GetMapping("/teams/{id}")
    public ResponseEntity<Team> getTeam(@PathVariable Long id) {
        Team team = matchService.getTeamById(id);
        return team != null ? ResponseEntity.ok(team) : ResponseEntity.notFound().build();
    }

    @GetMapping("/teams/{id}/players")
    public ResponseEntity<List<Player>> getTeamPlayers(@PathVariable Long id) {
        return ResponseEntity.ok(matchService.getTeamPlayers(id));
    }

    @GetMapping("/teams/{id}/coaches")
    public ResponseEntity<List<Coach>> getTeamCoaches(@PathVariable Long id) {
        return ResponseEntity.ok(matchService.getTeamCoaches(id));
    }

    @GetMapping("/teams/{id}/matches")
    public ResponseEntity<List<MatchVO>> getTeamMatches(@PathVariable Long id) {
        return ResponseEntity.ok(matchService.getTeamMatches(id));
    }
}