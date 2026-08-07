### Task 3: MyBatis-Plus Mapper 灞?
**Files:**
- Create: `backend/src/main/java/com/football/mapper/TeamMapper.java`
- Create: `backend/src/main/java/com/football/mapper/MatchMapper.java`
- Create: `backend/src/main/java/com/football/mapper/UserMapper.java`
- Create: `backend/src/main/java/com/football/mapper/PredictionMapper.java`
- Create: `backend/src/main/java/com/football/mapper/DiscussionMapper.java`
- Create: `backend/src/main/java/com/football/mapper/ReplyMapper.java`
- Create: `backend/src/main/java/com/football/config/MyBatisPlusConfig.java`

**Interfaces:**
- Consumes: Entity classes from Task 2
- Produces: Mapper interfaces with custom queries for standings, leaderboard, bracket data

- [ ] **Step 1: 鍒涘缓 TeamMapper**

```java
package com.football.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.football.entity.Team;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface TeamMapper extends BaseMapper<Team> {
}
```

- [ ] **Step 2: 鍒涘缓 MatchMapper锛堝惈鑷畾涔夋煡璇級**

```java
package com.football.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.football.entity.Match;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Select;
import java.util.List;

@Mapper
public interface MatchMapper extends BaseMapper<Match> {

    @Select("SELECT m.*, ht.name as home_team_name, at.name as away_team_name " +
            "FROM matches m " +
            "JOIN teams ht ON m.home_team_id = ht.id " +
            "JOIN teams at ON m.away_team_id = at.id " +
            "WHERE m.stage = 'GROUP' AND m.group_name = #{groupName} " +
            "ORDER BY m.match_date")
    List<Match> findByGroup(String groupName);

    @Select("SELECT m.*, ht.name as home_team_name, at.name as away_team_name " +
            "FROM matches m " +
            "JOIN teams ht ON m.home_team_id = ht.id " +
            "JOIN teams at ON m.away_team_id = at.id " +
            "WHERE m.stage = #{stage} " +
            "ORDER BY m.match_date")
    List<Match> findByStage(String stage);
}
```

- [ ] **Step 3: 鍒涘缓 UserMapper**

```java
package com.football.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.football.entity.User;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Select;

@Mapper
public interface UserMapper extends BaseMapper<User> {
    @Select("SELECT * FROM users WHERE username = #{username}")
    User findByUsername(String username);
}
```

- [ ] **Step 4: 鍒涘缓 PredictionMapper锛堝惈鎺掕姒滄煡璇級**

```java
package com.football.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.football.entity.Prediction;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Select;
import java.util.List;
import java.util.Map;

@Mapper
public interface PredictionMapper extends BaseMapper<Prediction> {

    @Select("SELECT u.username, SUM(p.points) as total_points, COUNT(p.id) as total_predictions " +
            "FROM predictions p JOIN users u ON p.user_id = u.id " +
            "GROUP BY u.id, u.username " +
            "ORDER BY total_points DESC")
    List<Map<String, Object>> getLeaderboard();
}
```

- [ ] **Step 5: 鍒涘缓 DiscussionMapper 鍜?ReplyMapper**

```java
package com.football.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.football.entity.Discussion;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Select;

@Mapper
public interface DiscussionMapper extends BaseMapper<Discussion> {
    @Select("SELECT * FROM discussions WHERE match_id = #{matchId}")
    Discussion findByMatchId(Long matchId);
}
```

```java
package com.football.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.football.entity.Reply;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Select;
import java.util.List;

@Mapper
public interface ReplyMapper extends BaseMapper<Reply> {
    @Select("SELECT r.*, u.username FROM replies r " +
            "JOIN users u ON r.user_id = u.id " +
            "WHERE r.discussion_id = #{discussionId} " +
            "ORDER BY r.created_at DESC")
    List<Reply> findByDiscussionId(Long discussionId);
}
```

- [ ] **Step 6: 鍒涘缓 MyBatisPlusConfig**

```java
package com.football.config;

import com.baomidou.mybatisplus.extension.plugins.MybatisPlusInterceptor;
import com.baomidou.mybatisplus.extension.plugins.inner.PaginationInnerInterceptor;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class MyBatisPlusConfig {
    @Bean
    public MybatisPlusInterceptor mybatisPlusInterceptor() {
        MybatisPlusInterceptor interceptor = new MybatisPlusInterceptor();
        interceptor.addInnerInterceptor(new PaginationInnerInterceptor());
        return interceptor;
    }
}
```

- [ ] **Step 7: 鎻愪氦**

```bash
git add backend/src/main/java/com/football/mapper/ backend/src/main/java/com/football/config/MyBatisPlusConfig.java
git commit -m "feat: MyBatis-Plus mapper layer with custom queries"
```

---


