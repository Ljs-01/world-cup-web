# Task 2 Report: 数据库实体与初始化脚本

## Status: DONE

## Commits
- `904cb88` - feat: database entities and seed data

## Files Created (8)
- `backend/src/main/java/com/football/entity/Team.java`
- `backend/src/main/java/com/football/entity/Match.java`
- `backend/src/main/java/com/football/entity/User.java`
- `backend/src/main/java/com/football/entity/Prediction.java`
- `backend/src/main/java/com/football/entity/Discussion.java`
- `backend/src/main/java/com/football/entity/Reply.java`
- `backend/src/main/resources/schema.sql`
- `backend/src/main/resources/data.sql`

## Test Summary
- 6 JPA entity classes created with MyBatis-Plus annotations (Lombok @Data, @TableName, @TableId)
- 1 schema.sql: 6 tables (teams, matches, users, predictions, discussions, replies) with foreign keys and unique constraints
- 1 data.sql: 48 teams, 80 matches (48 group + 32 knockout), 80 discussions
- Seed data covers full 2026 World Cup bracket: Group stage → R32 → R16 → QF → SF → 3RD → FINAL
- Winner: Argentina (defeated Brazil on penalties in final, 1-1)

## Concerns
- None

## Fix: Penalty-decided knockout match winners

**Issue from review:** 5 knockout matches had `winner = 'DRAW'` but a team actually advanced on penalties.

**Changes in `data.sql`:**
| Match ID | Stage | Matchup | Score | Old Winner | New Winner | Reason |
|----------|-------|---------|-------|------------|------------|--------|
| 56 | R32 | Algeria vs Wales | 1-1 | DRAW | HOME | Algeria (W56) advanced to R16 vs Croatia |
| 67 | R16 | Italy vs Belgium | 1-1 | DRAW | HOME | Italy (W67) advanced to QF vs Croatia |
| 78 | SF | Brazil vs Portugal | 1-1 | DRAW | HOME | Brazil (W78) advanced to Final vs Argentina |
| 79 | 3RD | Italy vs Portugal | 2-2 | DRAW | HOME | Italy won 3rd place on penalties |
| 80 | FINAL | Argentina vs Brazil | 1-1 | DRAW | HOME | Argentina won the World Cup on penalties |

**Determination method:** Each advancing team was identified from the bracket comment on the subsequent round's match. Scores unchanged (regular-time results).