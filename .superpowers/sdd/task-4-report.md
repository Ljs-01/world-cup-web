# Task 4 Report: DTOs and Utilities

## Status: COMPLETED

## Summary

Created 9 files total — 7 DTOs and 2 utility classes.

### Request DTOs (4)
- `dto/LoginRequest.java` — username + password
- `dto/RegisterRequest.java` — username + password
- `dto/PredictionRequest.java` — matchId, homeScore, awayScore
- `dto/ReplyRequest.java` — content

### Response VOs (3)
- `dto/MatchVO.java` — match details with team names, stage, group, scores, status
- `dto/StandingVO.java` — team standings with played/won/drawn/lost/GF/GA/GD/points
- `dto/LeaderboardVO.java` — username, totalPoints, totalPredictions

### Utilities (2)
- `util/JwtUtil.java` — JWT generation, validation, username extraction using jjwt 0.12.3 API
- `util/PasswordUtil.java` — BCrypt password hashing and matching via Spring Security

## Verification

```
mvn compile — BUILD SUCCESS (23 source files compiled, ~1.5s)
```

## Commits

```
d8d8dce feat: DTOs, JWT and password utilities
```

## Concerns

None. All DTOs and utilities follow the spec exactly. JWT secret and expiration are read from `application.yml` which is already configured.