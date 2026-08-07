### Task 7: 后端控制器层 - Report

**Status:** COMPLETE

**Files created (5):**
- `backend/src/main/java/com/football/controller/AuthController.java` - POST /api/auth/register, POST /api/auth/login
- `backend/src/main/java/com/football/controller/MatchController.java` - GET /api/matches, GET /api/matches/{id}, GET /api/standings, GET /api/bracket
- `backend/src/main/java/com/football/controller/PredictionController.java` - POST /api/predictions, GET /api/predictions/mine
- `backend/src/main/java/com/football/controller/DiscussionController.java` - GET /api/discussions/{matchId}, POST /api/discussions/{matchId}/replies
- `backend/src/main/java/com/football/controller/LeaderboardController.java` - GET /api/leaderboard

**Compilation:** mvn compile - BUILD SUCCESS (41 source files, 0 errors)

**Commit:** `feat: REST controllers for all API endpoints`

**Concerns:** None. All controllers match the service interfaces exactly as defined in prior tasks.