# Task 3 Report: MyBatis-Plus Mapper 层

## Status: COMPLETED

## Files Created

| File | Description |
|------|-------------|
| `mapper/TeamMapper.java` | BaseMapper wrapper for teams table |
| `mapper/MatchMapper.java` | BaseMapper + findByGroup(), findByStage() custom queries |
| `mapper/UserMapper.java` | BaseMapper + findByUsername() custom query |
| `mapper/PredictionMapper.java` | BaseMapper + getLeaderboard() aggregation query |
| `mapper/DiscussionMapper.java` | BaseMapper + findByMatchId() custom query |
| `mapper/ReplyMapper.java` | BaseMapper + findByDiscussionId() with JOIN on users |
| `config/MyBatisPlusConfig.java` | MyBatis-Plus interceptor config with pagination plugin |

## Commit

- Commit: `95fcb34` — `feat: MyBatis-Plus mapper layer with custom queries`
- 7 files changed, 110 insertions

## Compilation

```
mvn compile → BUILD SUCCESS (14 source files compiled)
```

## Custom Queries

| Mapper | Method | SQL Type |
|--------|--------|----------|
| MatchMapper | `findByGroup(groupName)` | JOIN teams for group-stage matches |
| MatchMapper | `findByStage(stage)` | JOIN teams for knockout-stage matches |
| UserMapper | `findByUsername(username)` | Simple lookup by username |
| PredictionMapper | `getLeaderboard()` | Aggregation: SUM points, COUNT predictions, GROUP BY user |
| DiscussionMapper | `findByMatchId(matchId)` | Simple lookup by match_id |
| ReplyMapper | `findByDiscussionId(discussionId)` | JOIN users, ORDER BY created_at DESC |

## Concerns

- None. All interfaces extend BaseMapper correctly, custom queries use annotation-based SQL matching the entity table/column names. Compilation clean.