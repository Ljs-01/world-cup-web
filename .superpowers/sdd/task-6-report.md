## Task 6 Report: 后端业务服务层

### Status: COMPLETE

### Files Created
| File | Path |
|------|------|
| UserService | `backend/src/main/java/com/football/service/UserService.java` |
| UserServiceImpl | `backend/src/main/java/com/football/service/impl/UserServiceImpl.java` |
| MatchService | `backend/src/main/java/com/football/service/MatchService.java` |
| MatchServiceImpl | `backend/src/main/java/com/football/service/impl/MatchServiceImpl.java` |
| PredictionService | `backend/src/main/java/com/football/service/PredictionService.java` |
| PredictionServiceImpl | `backend/src/main/java/com/football/service/impl/PredictionServiceImpl.java` |
| DiscussionService | `backend/src/main/java/com/football/service/DiscussionService.java` |
| DiscussionServiceImpl | `backend/src/main/java/com/football/service/impl/DiscussionServiceImpl.java` |
| DataInitService | `backend/src/main/java/com/football/service/DataInitService.java` |
| DataInitServiceImpl | `backend/src/main/java/com/football/service/impl/DataInitServiceImpl.java` |

### Files Modified
| File | Change |
|------|--------|
| `backend/pom.xml` | Updated Lombok to 1.18.38 for JDK 25 compatibility; added maven-compiler-plugin annotation processor path |

### Commit
- `bda1cfc` - feat: business service layer - match, prediction, discussion, user, data init

### Compilation
- `mvn clean compile` - BUILD SUCCESS (36 source files)

### Implementation Summary
- **UserService**: Registration (username uniqueness check, password hashing) and login (credential validation, JWT token generation)
- **MatchService**: Match listing via LambdaQueryWrapper (stage/group filtering), detail lookup, standings calculation (W/D/L/PTS/GF/GA/GD), knockout bracket retrieval
- **PredictionService**: Prediction submission with duplicate-prevention and auto-scoring (1pt for correct result, 3pts for exact score), user prediction history, leaderboard
- **DiscussionService**: Discussion thread lookup by match ID, reply posting with user validation, reply listing with username resolution
- **DataInitService**: `@PostConstruct` auto-creation of discussion threads for all matches on startup

### Design Decisions
- MatchService uses `LambdaQueryWrapper` + `toMatchVO` pattern instead of the unused `@Select` annotations on MatchMapper
- Standings algorithm: 3pts for win, 1pt for draw, 0pts for loss; sorted by points → goal difference → goals for
- Prediction scoring: 1 point for correct outcome (win/loss/draw), 3 bonus points for exact score (total 4 possible)
- Knockout bracket stages: R32, R16, QF, SF, FINAL

### Concerns
- Lombok 1.18.30 (Spring Boot 3.2.0 default) is incompatible with JDK 25; upgraded to 1.18.38 which required explicit maven-compiler-plugin annotationProcessorPaths configuration
- MyBatis-Plus `@Select` methods on MatchMapper (`findByGroup`, `findByStage`) remain unused per instructions
- `DataInitServiceImpl.initDiscussions()` calls `teamMapper.selectById()` and `discussionMapper.findByMatchId()` in a loop for each match — acceptable for startup but could be optimized with batch queries if match count grows large