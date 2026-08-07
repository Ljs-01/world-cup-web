### Task 2: 鏁版嵁搴撳疄浣撲笌鍒濆鍖栬剼鏈?
**Files:**
- Create: `backend/src/main/java/com/football/entity/Team.java`
- Create: `backend/src/main/java/com/football/entity/Match.java`
- Create: `backend/src/main/java/com/football/entity/User.java`
- Create: `backend/src/main/java/com/football/entity/Prediction.java`
- Create: `backend/src/main/java/com/football/entity/Discussion.java`
- Create: `backend/src/main/java/com/football/entity/Reply.java`
- Create: `backend/src/main/resources/schema.sql`
- Create: `backend/src/main/resources/data.sql`

**Interfaces:**
- Consumes: none
- Produces: `Team`, `Match`, `User`, `Prediction`, `Discussion`, `Reply` 瀹炰綋绫伙紝SQL寤鸿〃鍜屾暟鎹瀛愯剼鏈?
- [ ] **Step 1: 鍒涘缓 Team 瀹炰綋**

```java
package com.football.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

@Data
@TableName("teams")
public class Team {
    @TableId(type = IdType.AUTO)
    private Long id;
    private String name;
    private String fifaCode;
    private String flagUrl;
    private String groupName;
}
```

- [ ] **Step 2: 鍒涘缓 Match 瀹炰綋**

```java
package com.football.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;
import java.time.LocalDateTime;

@Data
@TableName("matches")
public class Match {
    @TableId(type = IdType.AUTO)
    private Long id;
    private Long homeTeamId;
    private Long awayTeamId;
    private String stage;
    private String groupName;
    private LocalDateTime matchDate;
    private String status;
    private Integer homeScore;
    private Integer awayScore;
    private String winner;
}
```

- [ ] **Step 3: 鍒涘缓 User 瀹炰綋**

```java
package com.football.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;
import java.time.LocalDateTime;

@Data
@TableName("users")
public class User {
    @TableId(type = IdType.AUTO)
    private Long id;
    private String username;
    private String password;
    private LocalDateTime createdAt;
}
```

- [ ] **Step 4: 鍒涘缓 Prediction 瀹炰綋**

```java
package com.football.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;
import java.time.LocalDateTime;

@Data
@TableName("predictions")
public class Prediction {
    @TableId(type = IdType.AUTO)
    private Long id;
    private Long userId;
    private Long matchId;
    private Integer homeScore;
    private Integer awayScore;
    private String predictedResult;
    private Integer points;
    private LocalDateTime createdAt;
}
```

- [ ] **Step 5: 鍒涘缓 Discussion 瀹炰綋**

```java
package com.football.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;
import java.time.LocalDateTime;

@Data
@TableName("discussions")
public class Discussion {
    @TableId(type = IdType.AUTO)
    private Long id;
    private Long matchId;
    private String title;
    private LocalDateTime createdAt;
}
```

- [ ] **Step 6: 鍒涘缓 Reply 瀹炰綋**

```java
package com.football.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;
import java.time.LocalDateTime;

@Data
@TableName("replies")
public class Reply {
    @TableId(type = IdType.AUTO)
    private Long id;
    private Long discussionId;
    private Long userId;
    private String content;
    private LocalDateTime createdAt;
}
```

- [ ] **Step 7: 鍒涘缓寤鸿〃鑴氭湰 schema.sql**

```sql
CREATE TABLE IF NOT EXISTS teams (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    fifa_code VARCHAR(10),
    flag_url VARCHAR(500),
    group_name VARCHAR(10)
);

CREATE TABLE IF NOT EXISTS matches (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    home_team_id BIGINT NOT NULL,
    away_team_id BIGINT NOT NULL,
    stage VARCHAR(20) NOT NULL DEFAULT 'GROUP',
    group_name VARCHAR(10),
    match_date DATETIME NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'SCHEDULED',
    home_score INT,
    away_score INT,
    winner VARCHAR(10),
    FOREIGN KEY (home_team_id) REFERENCES teams(id),
    FOREIGN KEY (away_team_id) REFERENCES teams(id)
);

CREATE TABLE IF NOT EXISTS users (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS predictions (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT NOT NULL,
    match_id BIGINT NOT NULL,
    home_score INT NOT NULL,
    away_score INT NOT NULL,
    predicted_result VARCHAR(10),
    points INT DEFAULT 0,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (match_id) REFERENCES matches(id),
    UNIQUE KEY uk_user_match (user_id, match_id)
);

CREATE TABLE IF NOT EXISTS discussions (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    match_id BIGINT NOT NULL UNIQUE,
    title VARCHAR(200) NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (match_id) REFERENCES matches(id)
);

CREATE TABLE IF NOT EXISTS replies (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    discussion_id BIGINT NOT NULL,
    user_id BIGINT NOT NULL,
    content TEXT NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (discussion_id) REFERENCES discussions(id),
    FOREIGN KEY (user_id) REFERENCES users(id)
);
```

- [ ] **Step 8: 鍒涘缓绉嶅瓙鏁版嵁 data.sql锛?026涓栫晫鏉?8鏀悆闃?閮ㄥ垎璧涚▼+缁撴灉锛?*

The seed data includes all 48 teams with their group assignments, all group stage matches with actual results, and knockout stage bracket with results. Create `data.sql` with comprehensive INSERT statements for teams, matches, and discussions.

- [ ] **Step 9: 鎻愪氦**

```bash
git add backend/src/main/java/com/football/entity/ backend/src/main/resources/
git commit -m "feat: database entities and seed data"
```

---


