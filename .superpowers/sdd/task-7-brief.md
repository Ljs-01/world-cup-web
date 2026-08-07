### Task 7: 鍚庣鎺у埗鍣ㄥ眰

**Files:**
- Create: `backend/src/main/java/com/football/controller/AuthController.java`
- Create: `backend/src/main/java/com/football/controller/MatchController.java`
- Create: `backend/src/main/java/com/football/controller/PredictionController.java`
- Create: `backend/src/main/java/com/football/controller/DiscussionController.java`
- Create: `backend/src/main/java/com/football/controller/LeaderboardController.java`

**Interfaces:**
- Consumes: Services from Task 6
- Produces: REST API endpoints matching the spec

- [ ] **Step 1: 鍒涘缓 AuthController**

```java
package com.football.controller;

import com.football.dto.LoginRequest;
import com.football.dto.RegisterRequest;
import com.football.service.UserService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.Map;

@RestController
@RequestMapping("/api/auth")
public class AuthController {

    private final UserService userService;

    public AuthController(UserService userService) {
        this.userService = userService;
    }

    @PostMapping("/register")
    public ResponseEntity<Map<String, Object>> register(@RequestBody RegisterRequest request) {
        return ResponseEntity.ok(userService.register(request));
    }

    @PostMapping("/login")
    public ResponseEntity<Map<String, Object>> login(@RequestBody LoginRequest request) {
        return ResponseEntity.ok(userService.login(request));
    }
}
```

- [ ] **Step 2: 鍒涘缓 MatchController**

```java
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
```

- [ ] **Step 3: 鍒涘缓 PredictionController**

```java
package com.football.controller;

import com.football.dto.PredictionRequest;
import com.football.service.PredictionService;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.Authentication;
import org.springframework.web.bind.annotation.*;

import java.util.Map;

@RestController
@RequestMapping("/api")
public class PredictionController {

    private final PredictionService predictionService;

    public PredictionController(PredictionService predictionService) {
        this.predictionService = predictionService;
    }

    @PostMapping("/predictions")
    public ResponseEntity<Map<String, Object>> submitPrediction(
            @RequestBody PredictionRequest request,
            Authentication authentication) {
        String username = authentication.getName();
        return ResponseEntity.ok(predictionService.submitPrediction(request, username));
    }

    @GetMapping("/predictions/mine")
    public ResponseEntity<?> getMyPredictions(Authentication authentication) {
        return ResponseEntity.ok(predictionService.getMyPredictions(authentication.getName()));
    }
}
```

- [ ] **Step 4: 鍒涘缓 DiscussionController**

```java
package com.football.controller;

import com.football.dto.ReplyRequest;
import com.football.entity.Discussion;
import com.football.service.DiscussionService;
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
        }
        return ResponseEntity.ok(result);
    }

    @PostMapping("/{matchId}/replies")
    public ResponseEntity<Map<String, Object>> addReply(
            @PathVariable Long matchId,
            @RequestBody ReplyRequest request,
            Authentication authentication) {
        return ResponseEntity.ok(discussionService.addReply(matchId, request.getContent(), authentication.getName()));
    }
}
```

- [ ] **Step 5: 鍒涘缓 LeaderboardController**

```java
package com.football.controller;

import com.football.dto.LeaderboardVO;
import com.football.service.PredictionService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api")
public class LeaderboardController {

    private final PredictionService predictionService;

    public LeaderboardController(PredictionService predictionService) {
        this.predictionService = predictionService;
    }

    @GetMapping("/leaderboard")
    public ResponseEntity<List<LeaderboardVO>> getLeaderboard() {
        return ResponseEntity.ok(predictionService.getLeaderboard());
    }
}
```

- [ ] **Step 6: 鎻愪氦**

```bash
git add backend/src/main/java/com/football/controller/
git commit -m "feat: REST controllers for all API endpoints"
```

---


