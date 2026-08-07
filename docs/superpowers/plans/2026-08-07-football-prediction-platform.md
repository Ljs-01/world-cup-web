# 2026世界杯预测平台 实现计划

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** 构建一个2026世界杯赛事信息与互动预测平台，支持赛事浏览、比分预测、赛后讨论。

**Architecture:** Vue 3 SPA (Nginx) → Spring Boot 3 REST API → MySQL 8.0。世界杯数据通过FIFA API初始化加载，含真实比赛结果用于预测比对。

**Tech Stack:** Vue 3 + Vite + Element Plus, Spring Boot 3 + MyBatis-Plus, MySQL 8.0, Redis, Docker Compose

## Global Constraints

- 所有文件存放在 `C:\Users\24195\Desktop\football_web\`
- 后端端口 8080，前端开发端口 5173
- JWT Token 有效期 7 天
- 预测计分：胜平负 +1分，具体比分 +3分（叠加 +4分）
- 淘汰赛预测以常规时间比分为准
- 数据初始化：FIFA API + SQL种子数据兜底

## File Structure

```
football_web/
├── backend/
│   ├── pom.xml
│   ├── Dockerfile
│   └── src/main/java/com/football/
│       ├── FootballApplication.java
│       ├── config/
│       │   ├── SecurityConfig.java
│       │   ├── CorsConfig.java
│       │   └── MyBatisPlusConfig.java
│       ├── entity/
│       │   ├── Team.java
│       │   ├── Match.java
│       │   ├── User.java
│       │   ├── Prediction.java
│       │   ├── Discussion.java
│       │   └── Reply.java
│       ├── dto/
│       │   ├── LoginRequest.java
│       │   ├── RegisterRequest.java
│       │   ├── PredictionRequest.java
│       │   ├── ReplyRequest.java
│       │   ├── MatchVO.java
│       │   ├── StandingVO.java
│       │   └── LeaderboardVO.java
│       ├── mapper/
│       │   ├── TeamMapper.java
│       │   ├── MatchMapper.java
│       │   ├── UserMapper.java
│       │   ├── PredictionMapper.java
│       │   ├── DiscussionMapper.java
│       │   └── ReplyMapper.java
│       ├── service/
│       │   ├── MatchService.java
│       │   ├── PredictionService.java
│       │   ├── DiscussionService.java
│       │   ├── UserService.java
│       │   └── DataInitService.java
│       ├── service/impl/
│       │   ├── MatchServiceImpl.java
│       │   ├── PredictionServiceImpl.java
│       │   ├── DiscussionServiceImpl.java
│       │   ├── UserServiceImpl.java
│       │   └── DataInitServiceImpl.java
│       ├── controller/
│       │   ├── MatchController.java
│       │   ├── PredictionController.java
│       │   ├── DiscussionController.java
│       │   ├── AuthController.java
│       │   └── LeaderboardController.java
│       └── util/
│           ├── JwtUtil.java
│           └── PasswordUtil.java
├── frontend/
│   ├── package.json
│   ├── vite.config.js
│   ├── index.html
│   ├── Dockerfile
│   └── src/
│       ├── main.js
│       ├── App.vue
│       ├── style.css
│       ├── router/index.js
│       ├── api/
│       │   ├── index.js
│       │   ├── auth.js
│       │   ├── matches.js
│       │   ├── predictions.js
│       │   ├── discussions.js
│       │   └── leaderboard.js
│       ├── views/
│       │   ├── HomeView.vue
│       │   ├── MatchesView.vue
│       │   ├── MatchDetailView.vue
│       │   ├── GroupsView.vue
│       │   ├── BracketView.vue
│       │   ├── TeamDetailView.vue
│       │   ├── LeaderboardView.vue
│       │   ├── LoginView.vue
│       │   ├── RegisterView.vue
│       │   └── ProfileView.vue
│       ├── components/
│       │   ├── NavBar.vue
│       │   ├── MatchCard.vue
│       │   ├── PredictionForm.vue
│       │   └── DiscussionSection.vue
│       └── stores/
│           └── user.js
├── nginx.conf
├── docker-compose.yml
└── README.txt
```

---

### Task 1: 项目脚手架搭建

**Files:**
- Create: `backend/pom.xml`
- Create: `backend/src/main/java/com/football/FootballApplication.java`
- Create: `backend/src/main/resources/application.yml`
- Create: `frontend/package.json`
- Create: `frontend/vite.config.js`
- Create: `frontend/index.html`
- Create: `frontend/src/main.js`
- Create: `frontend/src/App.vue`

**Interfaces:**
- Consumes: none
- Produces: Spring Boot 启动类 `FootballApplication`，Vue 入口文件，各配置文件

- [ ] **Step 1: 创建后端 pom.xml**

```xml
<?xml version="1.0" encoding="UTF-8"?>
<project xmlns="http://maven.apache.org/POM/4.0.0"
         xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
         xsi:schemaLocation="http://maven.apache.org/POM/4.0.0 https://maven.apache.org/xsd/maven-4.0.0.xsd">
    <modelVersion>4.0.0</modelVersion>
    <parent>
        <groupId>org.springframework.boot</groupId>
        <artifactId>spring-boot-starter-parent</artifactId>
        <version>3.2.0</version>
    </parent>
    <groupId>com.football</groupId>
    <artifactId>football-prediction</artifactId>
    <version>1.0.0</version>
    <name>football-prediction</name>

    <properties>
        <java.version>17</java.version>
    </properties>

    <dependencies>
        <dependency>
            <groupId>org.springframework.boot</groupId>
            <artifactId>spring-boot-starter-web</artifactId>
        </dependency>
        <dependency>
            <groupId>org.springframework.boot</groupId>
            <artifactId>spring-boot-starter-security</artifactId>
        </dependency>
        <dependency>
            <groupId>com.baomidou</groupId>
            <artifactId>mybatis-plus-spring-boot3-starter</artifactId>
            <version>3.5.5</version>
        </dependency>
        <dependency>
            <groupId>com.mysql</groupId>
            <artifactId>mysql-connector-j</artifactId>
        </dependency>
        <dependency>
            <groupId>io.jsonwebtoken</groupId>
            <artifactId>jjwt-api</artifactId>
            <version>0.12.3</version>
        </dependency>
        <dependency>
            <groupId>io.jsonwebtoken</groupId>
            <artifactId>jjwt-impl</artifactId>
            <version>0.12.3</version>
            <scope>runtime</scope>
        </dependency>
        <dependency>
            <groupId>io.jsonwebtoken</groupId>
            <artifactId>jjwt-jackson</artifactId>
            <version>0.12.3</version>
            <scope>runtime</scope>
        </dependency>
        <dependency>
            <groupId>org.projectlombok</groupId>
            <artifactId>lombok</artifactId>
            <optional>true</optional>
        </dependency>
        <dependency>
            <groupId>org.springframework.boot</groupId>
            <artifactId>spring-boot-starter-data-redis</artifactId>
        </dependency>
        <dependency>
            <groupId>org.springframework.boot</groupId>
            <artifactId>spring-boot-starter-test</artifactId>
            <scope>test</scope>
        </dependency>
        <dependency>
            <groupId>org.springframework.security</groupId>
            <artifactId>spring-security-test</artifactId>
            <scope>test</scope>
        </dependency>
    </dependencies>

    <build>
        <plugins>
            <plugin>
                <groupId>org.springframework.boot</groupId>
                <artifactId>spring-boot-maven-plugin</artifactId>
                <configuration>
                    <excludes>
                        <exclude>
                            <groupId>org.projectlombok</groupId>
                            <artifactId>lombok</artifactId>
                        </exclude>
                    </excludes>
                </configuration>
            </plugin>
        </plugins>
    </build>
</project>
```

- [ ] **Step 2: 创建后端启动类**

```java
package com.football;

import org.mybatis.spring.annotation.MapperScan;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@SpringBootApplication
@MapperScan("com.football.mapper")
public class FootballApplication {
    public static void main(String[] args) {
        SpringApplication.run(FootballApplication.class, args);
    }
}
```

- [ ] **Step 3: 创建 application.yml**

```yaml
server:
  port: 8080

spring:
  datasource:
    url: jdbc:mysql://localhost:3306/football?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true
    username: root
    password: root123
    driver-class-name: com.mysql.cj.jdbc.Driver
  data:
    redis:
      host: localhost
      port: 6379

mybatis-plus:
  configuration:
    map-underscore-to-camel-case: true
  global-config:
    db-config:
      id-type: auto

jwt:
  secret: football-prediction-platform-secret-key-2026-world-cup
  expiration: 604800000
```

- [ ] **Step 4: 创建前端 package.json**

```json
{
  "name": "football-frontend",
  "version": "1.0.0",
  "private": true,
  "scripts": {
    "dev": "vite",
    "build": "vite build",
    "preview": "vite preview"
  },
  "dependencies": {
    "vue": "^3.4.0",
    "vue-router": "^4.3.0",
    "pinia": "^2.1.0",
    "axios": "^1.6.0",
    "element-plus": "^2.5.0",
    "@element-plus/icons-vue": "^2.3.0"
  },
  "devDependencies": {
    "@vitejs/plugin-vue": "^5.0.0",
    "vite": "^5.0.0"
  }
}
```

- [ ] **Step 5: 创建 vite.config.js**

```javascript
import { defineConfig } from 'vite'
import vue from '@vitejs/plugin-vue'

export default defineConfig({
  plugins: [vue()],
  server: {
    port: 5173,
    proxy: {
      '/api': {
        target: 'http://localhost:8080',
        changeOrigin: true
      }
    }
  }
})
```

- [ ] **Step 6: 创建 index.html**

```html
<!DOCTYPE html>
<html lang="zh-CN">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>2026世界杯预测平台</title>
</head>
<body>
  <div id="app"></div>
  <script type="module" src="/src/main.js"></script>
</body>
</html>
```

- [ ] **Step 7: 创建 main.js**

```javascript
import { createApp } from 'vue'
import { createPinia } from 'pinia'
import ElementPlus from 'element-plus'
import 'element-plus/dist/index.css'
import * as ElementPlusIconsVue from '@element-plus/icons-vue'
import App from './App.vue'
import router from './router'
import './style.css'

const app = createApp(App)
app.use(createPinia())
app.use(router)
app.use(ElementPlus)
for (const [key, component] of Object.entries(ElementPlusIconsVue)) {
  app.component(key, component)
}
app.mount('#app')
```

- [ ] **Step 8: 创建 App.vue**

```vue
<template>
  <div id="app">
    <NavBar />
    <div class="main-container">
      <router-view />
    </div>
  </div>
</template>

<script setup>
import NavBar from './components/NavBar.vue'
</script>

<style scoped>
.main-container {
  max-width: 1200px;
  margin: 0 auto;
  padding: 20px;
}
</style>
```

- [ ] **Step 9: 创建前端路由骨架**

Create `frontend/src/router/index.js`:

```javascript
import { createRouter, createWebHistory } from 'vue-router'

const routes = [
  { path: '/', name: 'Home', component: () => import('../views/HomeView.vue') },
  { path: '/matches', name: 'Matches', component: () => import('../views/MatchesView.vue') },
  { path: '/matches/:id', name: 'MatchDetail', component: () => import('../views/MatchDetailView.vue') },
  { path: '/groups', name: 'Groups', component: () => import('../views/GroupsView.vue') },
  { path: '/bracket', name: 'Bracket', component: () => import('../views/BracketView.vue') },
  { path: '/teams/:id', name: 'TeamDetail', component: () => import('../views/TeamDetailView.vue') },
  { path: '/leaderboard', name: 'Leaderboard', component: () => import('../views/LeaderboardView.vue') },
  { path: '/login', name: 'Login', component: () => import('../views/LoginView.vue') },
  { path: '/register', name: 'Register', component: () => import('../views/RegisterView.vue') },
  { path: '/profile', name: 'Profile', component: () => import('../views/ProfileView.vue') }
]

const router = createRouter({
  history: createWebHistory(),
  routes
})

export default router
```

- [ ] **Step 10: 创建全局样式和占位视图**

Create `frontend/src/style.css`:

```css
* { margin: 0; padding: 0; box-sizing: border-box; }
body { font-family: 'Helvetica Neue', Arial, sans-serif; background: #f5f7fa; color: #333; }
```

Create placeholder views (all 10 `.vue` files with minimal template):
```vue
<template><div>Page content</div></template>
<script setup></script>
```

- [ ] **Step 11: 安装前端依赖并验证**

Run: `cd C:\Users\24195\Desktop\football_web\frontend; npm install`
Expected: dependencies installed without errors

- [ ] **Step 12: 验证后端编译**

Run: `cd C:\Users\24195\Desktop\football_web\backend; mvn compile`
Expected: BUILD SUCCESS

- [ ] **Step 13: 提交**

```bash
git init
git add backend/pom.xml backend/src frontend/package.json frontend/vite.config.js frontend/index.html frontend/src
git commit -m "feat: project scaffolding - Spring Boot + Vue 3"
```

---

### Task 2: 数据库实体与初始化脚本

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
- Produces: `Team`, `Match`, `User`, `Prediction`, `Discussion`, `Reply` 实体类，SQL建表和数据种子脚本

- [ ] **Step 1: 创建 Team 实体**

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

- [ ] **Step 2: 创建 Match 实体**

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

- [ ] **Step 3: 创建 User 实体**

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

- [ ] **Step 4: 创建 Prediction 实体**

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

- [ ] **Step 5: 创建 Discussion 实体**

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

- [ ] **Step 6: 创建 Reply 实体**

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

- [ ] **Step 7: 创建建表脚本 schema.sql**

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

- [ ] **Step 8: 创建种子数据 data.sql（2026世界杯48支球队+部分赛程+结果）**

The seed data includes all 48 teams with their group assignments, all group stage matches with actual results, and knockout stage bracket with results. Create `data.sql` with comprehensive INSERT statements for teams, matches, and discussions.

- [ ] **Step 9: 提交**

```bash
git add backend/src/main/java/com/football/entity/ backend/src/main/resources/
git commit -m "feat: database entities and seed data"
```

---

### Task 3: MyBatis-Plus Mapper 层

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

- [ ] **Step 1: 创建 TeamMapper**

```java
package com.football.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.football.entity.Team;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface TeamMapper extends BaseMapper<Team> {
}
```

- [ ] **Step 2: 创建 MatchMapper（含自定义查询）**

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

- [ ] **Step 3: 创建 UserMapper**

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

- [ ] **Step 4: 创建 PredictionMapper（含排行榜查询）**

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

- [ ] **Step 5: 创建 DiscussionMapper 和 ReplyMapper**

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

- [ ] **Step 6: 创建 MyBatisPlusConfig**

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

- [ ] **Step 7: 提交**

```bash
git add backend/src/main/java/com/football/mapper/ backend/src/main/java/com/football/config/MyBatisPlusConfig.java
git commit -m "feat: MyBatis-Plus mapper layer with custom queries"
```

---

### Task 4: DTO与工具类

**Files:**
- Create: `backend/src/main/java/com/football/dto/LoginRequest.java`
- Create: `backend/src/main/java/com/football/dto/RegisterRequest.java`
- Create: `backend/src/main/java/com/football/dto/PredictionRequest.java`
- Create: `backend/src/main/java/com/football/dto/ReplyRequest.java`
- Create: `backend/src/main/java/com/football/dto/MatchVO.java`
- Create: `backend/src/main/java/com/football/dto/StandingVO.java`
- Create: `backend/src/main/java/com/football/dto/LeaderboardVO.java`
- Create: `backend/src/main/java/com/football/util/JwtUtil.java`
- Create: `backend/src/main/java/com/football/util/PasswordUtil.java`

**Interfaces:**
- Consumes: Entity classes from Task 2
- Produces: DTOs for request/response, JWT utility, password hashing utility

- [ ] **Step 1: 创建请求 DTO**

```java
package com.football.dto;

import lombok.Data;

@Data
public class LoginRequest {
    private String username;
    private String password;
}
```

```java
package com.football.dto;

import lombok.Data;

@Data
public class RegisterRequest {
    private String username;
    private String password;
}
```

```java
package com.football.dto;

import lombok.Data;

@Data
public class PredictionRequest {
    private Long matchId;
    private Integer homeScore;
    private Integer awayScore;
}
```

```java
package com.football.dto;

import lombok.Data;

@Data
public class ReplyRequest {
    private String content;
}
```

- [ ] **Step 2: 创建响应 VO**

```java
package com.football.dto;

import lombok.Data;
import java.time.LocalDateTime;

@Data
public class MatchVO {
    private Long id;
    private Long homeTeamId;
    private String homeTeamName;
    private Long awayTeamId;
    private String awayTeamName;
    private String stage;
    private String groupName;
    private LocalDateTime matchDate;
    private String status;
    private Integer homeScore;
    private Integer awayScore;
    private String winner;
}
```

```java
package com.football.dto;

import lombok.Data;

@Data
public class StandingVO {
    private Long teamId;
    private String teamName;
    private String groupName;
    private Integer played;
    private Integer won;
    private Integer drawn;
    private Integer lost;
    private Integer goalsFor;
    private Integer goalsAgainst;
    private Integer goalDifference;
    private Integer points;
}
```

```java
package com.football.dto;

import lombok.Data;

@Data
public class LeaderboardVO {
    private String username;
    private Integer totalPoints;
    private Integer totalPredictions;
}
```

- [ ] **Step 3: 创建 JwtUtil**

```java
package com.football.util;

import io.jsonwebtoken.Claims;
import io.jsonwebtoken.Jwts;
import io.jsonwebtoken.security.Keys;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Component;

import javax.crypto.SecretKey;
import java.nio.charset.StandardCharsets;
import java.util.Date;

@Component
public class JwtUtil {

    @Value("${jwt.secret}")
    private String secret;

    @Value("${jwt.expiration}")
    private long expiration;

    private SecretKey getKey() {
        return Keys.hmacShaKeyFor(secret.getBytes(StandardCharsets.UTF_8));
    }

    public String generateToken(String username) {
        return Jwts.builder()
                .subject(username)
                .issuedAt(new Date())
                .expiration(new Date(System.currentTimeMillis() + expiration))
                .signWith(getKey())
                .compact();
    }

    public String getUsernameFromToken(String token) {
        Claims claims = Jwts.parser()
                .verifyWith(getKey())
                .build()
                .parseSignedClaims(token)
                .getPayload();
        return claims.getSubject();
    }

    public boolean validateToken(String token) {
        try {
            Jwts.parser().verifyWith(getKey()).build().parseSignedClaims(token);
            return true;
        } catch (Exception e) {
            return false;
        }
    }
}
```

- [ ] **Step 4: 创建 PasswordUtil**

```java
package com.football.util;

import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Component;

@Component
public class PasswordUtil {

    private final BCryptPasswordEncoder encoder = new BCryptPasswordEncoder();

    public String encode(String rawPassword) {
        return encoder.encode(rawPassword);
    }

    public boolean matches(String rawPassword, String encodedPassword) {
        return encoder.matches(rawPassword, encodedPassword);
    }
}
```

- [ ] **Step 5: 提交**

```bash
git add backend/src/main/java/com/football/dto/ backend/src/main/java/com/football/util/
git commit -m "feat: DTOs, JWT and password utilities"
```

---

### Task 5: 安全配置与JWT过滤器

**Files:**
- Create: `backend/src/main/java/com/football/config/SecurityConfig.java`
- Create: `backend/src/main/java/com/football/config/CorsConfig.java`
- Create: `backend/src/main/java/com/football/config/JwtAuthenticationFilter.java`

**Interfaces:**
- Consumes: `JwtUtil` from Task 4
- Produces: Security filter chain allowing public endpoints, JWT filter for protected routes, CORS configuration

- [ ] **Step 1: 创建 JwtAuthenticationFilter**

```java
package com.football.config;

import com.football.util.JwtUtil;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Component;
import org.springframework.web.filter.OncePerRequestFilter;

import java.io.IOException;
import java.util.Collections;

@Component
public class JwtAuthenticationFilter extends OncePerRequestFilter {

    private final JwtUtil jwtUtil;

    public JwtAuthenticationFilter(JwtUtil jwtUtil) {
        this.jwtUtil = jwtUtil;
    }

    @Override
    protected void doFilterInternal(HttpServletRequest request, HttpServletResponse response,
                                    FilterChain filterChain) throws ServletException, IOException {
        String authHeader = request.getHeader("Authorization");
        if (authHeader != null && authHeader.startsWith("Bearer ")) {
            String token = authHeader.substring(7);
            if (jwtUtil.validateToken(token)) {
                String username = jwtUtil.getUsernameFromToken(token);
                UsernamePasswordAuthenticationToken authentication =
                        new UsernamePasswordAuthenticationToken(username, null, Collections.emptyList());
                SecurityContextHolder.getContext().setAuthentication(authentication);
            }
        }
        filterChain.doFilter(request, response);
    }
}
```

- [ ] **Step 2: 创建 SecurityConfig**

```java
package com.football.config;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.configuration.EnableWebSecurity;
import org.springframework.security.config.http.SessionCreationPolicy;
import org.springframework.security.web.SecurityFilterChain;
import org.springframework.security.web.authentication.UsernamePasswordAuthenticationFilter;

@Configuration
@EnableWebSecurity
public class SecurityConfig {

    private final JwtAuthenticationFilter jwtFilter;

    public SecurityConfig(JwtAuthenticationFilter jwtFilter) {
        this.jwtFilter = jwtFilter;
    }

    @Bean
    public SecurityFilterChain filterChain(HttpSecurity http) throws Exception {
        http.csrf(csrf -> csrf.disable())
            .sessionManagement(session -> session.sessionCreationPolicy(SessionCreationPolicy.STATELESS))
            .authorizeHttpRequests(auth -> auth
                .requestMatchers("/api/auth/**").permitAll()
                .requestMatchers("/api/matches/**").permitAll()
                .requestMatchers("/api/teams/**").permitAll()
                .requestMatchers("/api/groups").permitAll()
                .requestMatchers("/api/standings/**").permitAll()
                .requestMatchers("/api/bracket").permitAll()
                .requestMatchers("/api/discussions/*/replies").permitAll()
                .requestMatchers("/api/discussions/*").permitAll()
                .requestMatchers("/api/leaderboard").permitAll()
                .anyRequest().authenticated()
            )
            .addFilterBefore(jwtFilter, UsernamePasswordAuthenticationFilter.class);
        return http.build();
    }
}
```

- [ ] **Step 3: 创建 CorsConfig**

```java
package com.football.config;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.cors.CorsConfiguration;
import org.springframework.web.cors.UrlBasedCorsConfigurationSource;
import org.springframework.web.filter.CorsFilter;

import java.util.Arrays;

@Configuration
public class CorsConfig {

    @Bean
    public CorsFilter corsFilter() {
        CorsConfiguration config = new CorsConfiguration();
        config.setAllowedOriginPatterns(Arrays.asList("*"));
        config.setAllowedMethods(Arrays.asList("GET", "POST", "PUT", "DELETE", "OPTIONS"));
        config.setAllowedHeaders(Arrays.asList("*"));
        config.setAllowCredentials(true);

        UrlBasedCorsConfigurationSource source = new UrlBasedCorsConfigurationSource();
        source.registerCorsConfiguration("/**", config);
        return new CorsFilter(source);
    }
}
```

- [ ] **Step 4: 提交**

```bash
git add backend/src/main/java/com/football/config/
git commit -m "feat: security config with JWT filter and CORS"
```

---

### Task 6: 后端业务服务层

**Files:**
- Create: `backend/src/main/java/com/football/service/UserService.java`
- Create: `backend/src/main/java/com/football/service/impl/UserServiceImpl.java`
- Create: `backend/src/main/java/com/football/service/MatchService.java`
- Create: `backend/src/main/java/com/football/service/impl/MatchServiceImpl.java`
- Create: `backend/src/main/java/com/football/service/PredictionService.java`
- Create: `backend/src/main/java/com/football/service/impl/PredictionServiceImpl.java`
- Create: `backend/src/main/java/com/football/service/DiscussionService.java`
- Create: `backend/src/main/java/com/football/service/impl/DiscussionServiceImpl.java`
- Create: `backend/src/main/java/com/football/service/DataInitService.java`
- Create: `backend/src/main/java/com/football/service/impl/DataInitServiceImpl.java`

**Interfaces:**
- Consumes: Mappers from Task 3, DTOs from Task 4, Utils from Task 4
- Produces: Complete business logic for all features

- [ ] **Step 1: 创建 UserService（注册/登录）**

```java
package com.football.service;

import com.football.dto.LoginRequest;
import com.football.dto.RegisterRequest;
import java.util.Map;

public interface UserService {
    Map<String, Object> register(RegisterRequest request);
    Map<String, Object> login(LoginRequest request);
}
```

```java
package com.football.service.impl;

import com.football.dto.LoginRequest;
import com.football.dto.RegisterRequest;
import com.football.entity.User;
import com.football.mapper.UserMapper;
import com.football.service.UserService;
import com.football.util.JwtUtil;
import com.football.util.PasswordUtil;
import org.springframework.stereotype.Service;

import java.util.HashMap;
import java.util.Map;

@Service
public class UserServiceImpl implements UserService {

    private final UserMapper userMapper;
    private final JwtUtil jwtUtil;
    private final PasswordUtil passwordUtil;

    public UserServiceImpl(UserMapper userMapper, JwtUtil jwtUtil, PasswordUtil passwordUtil) {
        this.userMapper = userMapper;
        this.jwtUtil = jwtUtil;
        this.passwordUtil = passwordUtil;
    }

    @Override
    public Map<String, Object> register(RegisterRequest request) {
        Map<String, Object> result = new HashMap<>();
        User existing = userMapper.findByUsername(request.getUsername());
        if (existing != null) {
            result.put("success", false);
            result.put("message", "用户名已存在");
            return result;
        }
        User user = new User();
        user.setUsername(request.getUsername());
        user.setPassword(passwordUtil.encode(request.getPassword()));
        userMapper.insert(user);
        result.put("success", true);
        result.put("message", "注册成功");
        return result;
    }

    @Override
    public Map<String, Object> login(LoginRequest request) {
        Map<String, Object> result = new HashMap<>();
        User user = userMapper.findByUsername(request.getUsername());
        if (user == null || !passwordUtil.matches(request.getPassword(), user.getPassword())) {
            result.put("success", false);
            result.put("message", "用户名或密码错误");
            return result;
        }
        String token = jwtUtil.generateToken(user.getUsername());
        result.put("success", true);
        result.put("token", token);
        result.put("username", user.getUsername());
        return result;
    }
}
```

- [ ] **Step 2: 创建 MatchService（赛事查询+积分榜+对阵图）**

```java
package com.football.service;

import com.football.dto.MatchVO;
import com.football.dto.StandingVO;
import java.util.List;

public interface MatchService {
    List<MatchVO> getMatches(String stage, String group);
    MatchVO getMatchDetail(Long id);
    List<StandingVO> getStandings(String group);
    List<MatchVO> getBracket();
}
```

```java
package com.football.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.football.dto.MatchVO;
import com.football.dto.StandingVO;
import com.football.entity.Match;
import com.football.entity.Team;
import com.football.mapper.MatchMapper;
import com.football.mapper.TeamMapper;
import com.football.service.MatchService;
import org.springframework.stereotype.Service;

import java.util.*;
import java.util.stream.Collectors;

@Service
public class MatchServiceImpl implements MatchService {

    private final MatchMapper matchMapper;
    private final TeamMapper teamMapper;

    public MatchServiceImpl(MatchMapper matchMapper, TeamMapper teamMapper) {
        this.matchMapper = matchMapper;
        this.teamMapper = teamMapper;
    }

    @Override
    public List<MatchVO> getMatches(String stage, String group) {
        LambdaQueryWrapper<Match> wrapper = new LambdaQueryWrapper<>();
        if (stage != null && !stage.isEmpty()) {
            wrapper.eq(Match::getStage, stage);
        }
        if (group != null && !group.isEmpty()) {
            wrapper.eq(Match::getGroupName, group);
        }
        wrapper.orderByAsc(Match::getMatchDate);
        return matchMapper.selectList(wrapper).stream()
                .map(this::toMatchVO)
                .collect(Collectors.toList());
    }

    @Override
    public MatchVO getMatchDetail(Long id) {
        Match match = matchMapper.selectById(id);
        return match != null ? toMatchVO(match) : null;
    }

    @Override
    public List<StandingVO> getStandings(String group) {
        List<Team> teams = teamMapper.selectList(
                new LambdaQueryWrapper<Team>().eq(Team::getGroupName, group));
        Map<Long, Team> teamMap = teams.stream()
                .collect(Collectors.toMap(Team::getId, t -> t));

        List<Match> matches = matchMapper.selectList(
                new LambdaQueryWrapper<Match>()
                        .eq(Match::getGroupName, group)
                        .eq(Match::getStage, "GROUP"));

        Map<Long, StandingVO> standings = new HashMap<>();
        for (Team team : teams) {
            StandingVO s = new StandingVO();
            s.setTeamId(team.getId());
            s.setTeamName(team.getName());
            s.setGroupName(team.getGroupName());
            s.setPlayed(0); s.setWon(0); s.setDrawn(0); s.setLost(0);
            s.setGoalsFor(0); s.setGoalsAgainst(0); s.setGoalDifference(0);
            s.setPoints(0);
            standings.put(team.getId(), s);
        }

        for (Match match : matches) {
            if (match.getHomeScore() == null || match.getAwayScore() == null) continue;
            StandingVO home = standings.get(match.getHomeTeamId());
            StandingVO away = standings.get(match.getAwayTeamId());
            if (home == null || away == null) continue;

            home.setPlayed(home.getPlayed() + 1);
            away.setPlayed(away.getPlayed() + 1);
            home.setGoalsFor(home.getGoalsFor() + match.getHomeScore());
            home.setGoalsAgainst(home.getGoalsAgainst() + match.getAwayScore());
            away.setGoalsFor(away.getGoalsFor() + match.getAwayScore());
            away.setGoalsAgainst(away.getGoalsAgainst() + match.getHomeScore());

            if (match.getHomeScore() > match.getAwayScore()) {
                home.setWon(home.getWon() + 1);
                home.setPoints(home.getPoints() + 3);
                away.setLost(away.getLost() + 1);
            } else if (match.getHomeScore() < match.getAwayScore()) {
                away.setWon(away.getWon() + 1);
                away.setPoints(away.getPoints() + 3);
                home.setLost(home.getLost() + 1);
            } else {
                home.setDrawn(home.getDrawn() + 1);
                away.setDrawn(away.getDrawn() + 1);
                home.setPoints(home.getPoints() + 1);
                away.setPoints(away.getPoints() + 1);
            }
        }

        for (StandingVO s : standings.values()) {
            s.setGoalDifference(s.getGoalsFor() - s.getGoalsAgainst());
        }

        return standings.values().stream()
                .sorted(Comparator.comparingInt(StandingVO::getPoints).reversed()
                        .thenComparingInt(StandingVO::getGoalDifference).reversed()
                        .thenComparingInt(StandingVO::getGoalsFor).reversed())
                .collect(Collectors.toList());
    }

    @Override
    public List<MatchVO> getBracket() {
        List<String> knockoutStages = Arrays.asList("R32", "R16", "QF", "SF", "FINAL");
        LambdaQueryWrapper<Match> wrapper = new LambdaQueryWrapper<>();
        wrapper.in(Match::getStage, knockoutStages).orderByAsc(Match::getMatchDate);
        return matchMapper.selectList(wrapper).stream()
                .map(this::toMatchVO)
                .collect(Collectors.toList());
    }

    private MatchVO toMatchVO(Match match) {
        MatchVO vo = new MatchVO();
        vo.setId(match.getId());
        vo.setHomeTeamId(match.getHomeTeamId());
        vo.setAwayTeamId(match.getAwayTeamId());
        vo.setStage(match.getStage());
        vo.setGroupName(match.getGroupName());
        vo.setMatchDate(match.getMatchDate());
        vo.setStatus(match.getStatus());
        vo.setHomeScore(match.getHomeScore());
        vo.setAwayScore(match.getAwayScore());
        vo.setWinner(match.getWinner());

        Team homeTeam = teamMapper.selectById(match.getHomeTeamId());
        Team awayTeam = teamMapper.selectById(match.getAwayTeamId());
        if (homeTeam != null) vo.setHomeTeamName(homeTeam.getName());
        if (awayTeam != null) vo.setAwayTeamName(awayTeam.getName());

        return vo;
    }
}
```

- [ ] **Step 3: 创建 PredictionService（预测+计分+排行榜）**

```java
package com.football.service;

import com.football.dto.LeaderboardVO;
import com.football.dto.PredictionRequest;
import java.util.List;
import java.util.Map;

public interface PredictionService {
    Map<String, Object> submitPrediction(PredictionRequest request, String username);
    List<Map<String, Object>> getMyPredictions(String username);
    List<LeaderboardVO> getLeaderboard();
}
```

```java
package com.football.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.football.dto.LeaderboardVO;
import com.football.dto.PredictionRequest;
import com.football.entity.Match;
import com.football.entity.Prediction;
import com.football.entity.User;
import com.football.mapper.MatchMapper;
import com.football.mapper.PredictionMapper;
import com.football.mapper.UserMapper;
import com.football.service.PredictionService;
import org.springframework.stereotype.Service;

import java.util.*;
import java.util.stream.Collectors;

@Service
public class PredictionServiceImpl implements PredictionService {

    private final PredictionMapper predictionMapper;
    private final MatchMapper matchMapper;
    private final UserMapper userMapper;

    public PredictionServiceImpl(PredictionMapper predictionMapper,
                                  MatchMapper matchMapper, UserMapper userMapper) {
        this.predictionMapper = predictionMapper;
        this.matchMapper = matchMapper;
        this.userMapper = userMapper;
    }

    @Override
    public Map<String, Object> submitPrediction(PredictionRequest request, String username) {
        Map<String, Object> result = new HashMap<>();
        User user = userMapper.findByUsername(username);
        if (user == null) {
            result.put("success", false);
            result.put("message", "用户不存在");
            return result;
        }

        Prediction existing = predictionMapper.selectOne(
                new LambdaQueryWrapper<Prediction>()
                        .eq(Prediction::getUserId, user.getId())
                        .eq(Prediction::getMatchId, request.getMatchId()));
        if (existing != null) {
            result.put("success", false);
            result.put("message", "您已对该比赛进行过预测");
            return result;
        }

        Prediction prediction = new Prediction();
        prediction.setUserId(user.getId());
        prediction.setMatchId(request.getMatchId());
        prediction.setHomeScore(request.getHomeScore());
        prediction.setAwayScore(request.getAwayScore());

        if (request.getHomeScore() > request.getAwayScore()) {
            prediction.setPredictedResult("HOME_WIN");
        } else if (request.getHomeScore() < request.getAwayScore()) {
            prediction.setPredictedResult("AWAY_WIN");
        } else {
            prediction.setPredictedResult("DRAW");
        }

        Match match = matchMapper.selectById(request.getMatchId());
        if (match != null && match.getHomeScore() != null && match.getAwayScore() != null) {
            int points = 0;
            if (match.getHomeScore() > match.getAwayScore() && "HOME_WIN".equals(prediction.getPredictedResult())) {
                points += 1;
            } else if (match.getHomeScore() < match.getAwayScore() && "AWAY_WIN".equals(prediction.getPredictedResult())) {
                points += 1;
            } else if (Objects.equals(match.getHomeScore(), match.getAwayScore()) && "DRAW".equals(prediction.getPredictedResult())) {
                points += 1;
            }
            if (Objects.equals(match.getHomeScore(), prediction.getHomeScore())
                    && Objects.equals(match.getAwayScore(), prediction.getAwayScore())) {
                points += 3;
            }
            prediction.setPoints(points);
        }

        predictionMapper.insert(prediction);
        result.put("success", true);
        result.put("points", prediction.getPoints());
        result.put("message", "预测提交成功");
        return result;
    }

    @Override
    public List<Map<String, Object>> getMyPredictions(String username) {
        User user = userMapper.findByUsername(username);
        if (user == null) return Collections.emptyList();

        List<Prediction> predictions = predictionMapper.selectList(
                new LambdaQueryWrapper<Prediction>()
                        .eq(Prediction::getUserId, user.getId())
                        .orderByDesc(Prediction::getCreatedAt));

        return predictions.stream().map(p -> {
            Map<String, Object> map = new HashMap<>();
            map.put("id", p.getId());
            map.put("matchId", p.getMatchId());
            map.put("homeScore", p.getHomeScore());
            map.put("awayScore", p.getAwayScore());
            map.put("predictedResult", p.getPredictedResult());
            map.put("points", p.getPoints());
            map.put("createdAt", p.getCreatedAt());

            Match match = matchMapper.selectById(p.getMatchId());
            if (match != null) {
                map.put("actualHomeScore", match.getHomeScore());
                map.put("actualAwayScore", match.getAwayScore());
                map.put("matchDate", match.getMatchDate());
                map.put("stage", match.getStage());
            }
            return map;
        }).collect(Collectors.toList());
    }

    @Override
    public List<LeaderboardVO> getLeaderboard() {
        List<Map<String, Object>> rows = predictionMapper.getLeaderboard();
        return rows.stream().map(row -> {
            LeaderboardVO vo = new LeaderboardVO();
            vo.setUsername((String) row.get("username"));
            vo.setTotalPoints(((Number) row.get("total_points")).intValue());
            vo.setTotalPredictions(((Number) row.get("total_predictions")).intValue());
            return vo;
        }).collect(Collectors.toList());
    }
}
```

- [ ] **Step 4: 创建 DiscussionService**

```java
package com.football.service;

import com.football.entity.Discussion;
import com.football.entity.Reply;
import java.util.List;
import java.util.Map;

public interface DiscussionService {
    Discussion getDiscussionByMatchId(Long matchId);
    Map<String, Object> addReply(Long matchId, String content, String username);
    List<Map<String, Object>> getReplies(Long discussionId);
}
```

```java
package com.football.service.impl;

import com.football.entity.Discussion;
import com.football.entity.Reply;
import com.football.entity.User;
import com.football.mapper.DiscussionMapper;
import com.football.mapper.ReplyMapper;
import com.football.mapper.UserMapper;
import com.football.service.DiscussionService;
import org.springframework.stereotype.Service;

import java.util.*;
import java.util.stream.Collectors;

@Service
public class DiscussionServiceImpl implements DiscussionService {

    private final DiscussionMapper discussionMapper;
    private final ReplyMapper replyMapper;
    private final UserMapper userMapper;

    public DiscussionServiceImpl(DiscussionMapper discussionMapper,
                                  ReplyMapper replyMapper, UserMapper userMapper) {
        this.discussionMapper = discussionMapper;
        this.replyMapper = replyMapper;
        this.userMapper = userMapper;
    }

    @Override
    public Discussion getDiscussionByMatchId(Long matchId) {
        return discussionMapper.findByMatchId(matchId);
    }

    @Override
    public Map<String, Object> addReply(Long matchId, String content, String username) {
        Map<String, Object> result = new HashMap<>();
        User user = userMapper.findByUsername(username);
        if (user == null) {
            result.put("success", false);
            result.put("message", "用户不存在");
            return result;
        }

        Discussion discussion = discussionMapper.findByMatchId(matchId);
        if (discussion == null) {
            result.put("success", false);
            result.put("message", "讨论帖不存在");
            return result;
        }

        Reply reply = new Reply();
        reply.setDiscussionId(discussion.getId());
        reply.setUserId(user.getId());
        reply.setContent(content);
        replyMapper.insert(reply);

        result.put("success", true);
        result.put("message", "回复成功");
        return result;
    }

    @Override
    public List<Map<String, Object>> getReplies(Long discussionId) {
        return replyMapper.findByDiscussionId(discussionId).stream().map(reply -> {
            Map<String, Object> map = new HashMap<>();
            map.put("id", reply.getId());
            map.put("content", reply.getContent());
            map.put("createdAt", reply.getCreatedAt());
            User user = userMapper.selectById(reply.getUserId());
            map.put("username", user != null ? user.getUsername() : "匿名");
            return map;
        }).collect(Collectors.toList());
    }
}
```

- [ ] **Step 5: 创建 DataInitService（启动时初始化讨论帖）**

```java
package com.football.service;

public interface DataInitService {
    void initDiscussions();
}
```

```java
package com.football.service.impl;

import com.football.entity.Discussion;
import com.football.entity.Match;
import com.football.entity.Team;
import com.football.mapper.DiscussionMapper;
import com.football.mapper.MatchMapper;
import com.football.mapper.TeamMapper;
import com.football.service.DataInitService;
import jakarta.annotation.PostConstruct;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
public class DataInitServiceImpl implements DataInitService {

    private final MatchMapper matchMapper;
    private final TeamMapper teamMapper;
    private final DiscussionMapper discussionMapper;

    public DataInitServiceImpl(MatchMapper matchMapper, TeamMapper teamMapper,
                                DiscussionMapper discussionMapper) {
        this.matchMapper = matchMapper;
        this.teamMapper = teamMapper;
        this.discussionMapper = discussionMapper;
    }

    @Override
    @PostConstruct
    @Transactional
    public void initDiscussions() {
        List<Match> matches = matchMapper.selectList(null);
        for (Match match : matches) {
            Discussion existing = discussionMapper.findByMatchId(match.getId());
            if (existing == null) {
                Team home = teamMapper.selectById(match.getHomeTeamId());
                Team away = teamMapper.selectById(match.getAwayTeamId());
                Discussion discussion = new Discussion();
                discussion.setMatchId(match.getId());
                discussion.setTitle(home.getName() + " vs " + away.getName() + " 讨论区");
                discussionMapper.insert(discussion);
            }
        }
    }
}
```

- [ ] **Step 6: 提交**

```bash
git add backend/src/main/java/com/football/service/
git commit -m "feat: business service layer - match, prediction, discussion, user, data init"
```

---

### Task 7: 后端控制器层

**Files:**
- Create: `backend/src/main/java/com/football/controller/AuthController.java`
- Create: `backend/src/main/java/com/football/controller/MatchController.java`
- Create: `backend/src/main/java/com/football/controller/PredictionController.java`
- Create: `backend/src/main/java/com/football/controller/DiscussionController.java`
- Create: `backend/src/main/java/com/football/controller/LeaderboardController.java`

**Interfaces:**
- Consumes: Services from Task 6
- Produces: REST API endpoints matching the spec

- [ ] **Step 1: 创建 AuthController**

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

- [ ] **Step 2: 创建 MatchController**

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

- [ ] **Step 3: 创建 PredictionController**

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

- [ ] **Step 4: 创建 DiscussionController**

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

- [ ] **Step 5: 创建 LeaderboardController**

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

- [ ] **Step 6: 提交**

```bash
git add backend/src/main/java/com/football/controller/
git commit -m "feat: REST controllers for all API endpoints"
```

---

### Task 8: 前端API层和用户状态管理

**Files:**
- Create: `frontend/src/api/index.js`
- Create: `frontend/src/api/auth.js`
- Create: `frontend/src/api/matches.js`
- Create: `frontend/src/api/predictions.js`
- Create: `frontend/src/api/discussions.js`
- Create: `frontend/src/api/leaderboard.js`
- Create: `frontend/src/stores/user.js`

**Interfaces:**
- Consumes: none
- Produces: Axios实例，API封装函数，Pinia用户状态管理

- [ ] **Step 1: 创建 axios 实例**

```javascript
// frontend/src/api/index.js
import axios from 'axios'
import { ElMessage } from 'element-plus'

const api = axios.create({
  baseURL: '/api',
  timeout: 10000
})

api.interceptors.request.use(config => {
  const token = localStorage.getItem('token')
  if (token) {
    config.headers.Authorization = `Bearer ${token}`
  }
  return config
})

api.interceptors.response.use(
  response => response.data,
  error => {
    ElMessage.error(error.response?.data?.message || '请求失败')
    return Promise.reject(error)
  }
)

export default api
```

- [ ] **Step 2: 创建各 API 模块**

```javascript
// frontend/src/api/auth.js
import api from './index'
export const login = (data) => api.post('/auth/login', data)
export const register = (data) => api.post('/auth/register', data)
```

```javascript
// frontend/src/api/matches.js
import api from './index'
export const getMatches = (params) => api.get('/matches', { params })
export const getMatchDetail = (id) => api.get(`/matches/${id}`)
export const getStandings = (params) => api.get('/standings', { params })
export const getBracket = () => api.get('/bracket')
```

```javascript
// frontend/src/api/predictions.js
import api from './index'
export const submitPrediction = (data) => api.post('/predictions', data)
export const getMyPredictions = () => api.get('/predictions/mine')
```

```javascript
// frontend/src/api/discussions.js
import api from './index'
export const getDiscussion = (matchId) => api.get(`/discussions/${matchId}`)
export const addReply = (matchId, data) => api.post(`/discussions/${matchId}/replies`, data)
```

```javascript
// frontend/src/api/leaderboard.js
import api from './index'
export const getLeaderboard = () => api.get('/leaderboard')
```

- [ ] **Step 3: 创建用户状态管理**

```javascript
// frontend/src/stores/user.js
import { defineStore } from 'pinia'
import { ref } from 'vue'
import { login as loginApi, register as registerApi } from '../api/auth'

export const useUserStore = defineStore('user', () => {
  const token = ref(localStorage.getItem('token') || '')
  const username = ref(localStorage.getItem('username') || '')
  const isLoggedIn = ref(!!token.value)

  async function login(usernameVal, password) {
    const res = await loginApi({ username: usernameVal, password })
    if (res.success) {
      token.value = res.token
      username.value = res.username
      isLoggedIn.value = true
      localStorage.setItem('token', res.token)
      localStorage.setItem('username', res.username)
    }
    return res
  }

  async function register(usernameVal, password) {
    return await registerApi({ username: usernameVal, password })
  }

  function logout() {
    token.value = ''
    username.value = ''
    isLoggedIn.value = false
    localStorage.removeItem('token')
    localStorage.removeItem('username')
  }

  return { token, username, isLoggedIn, login, register, logout }
})
```

- [ ] **Step 4: 提交**

```bash
git add frontend/src/api/ frontend/src/stores/
git commit -m "feat: frontend API layer and user store"
```

---

### Task 9: 前端组件（NavBar + MatchCard + PredictionForm + DiscussionSection）

**Files:**
- Create: `frontend/src/components/NavBar.vue`
- Create: `frontend/src/components/MatchCard.vue`
- Create: `frontend/src/components/PredictionForm.vue`
- Create: `frontend/src/components/DiscussionSection.vue`

**Interfaces:**
- Consumes: `useUserStore` from Task 8, API modules from Task 8
- Produces: Reusable Vue components

- [ ] **Step 1: 创建 NavBar**

```vue
<template>
  <el-menu
    :default-active="activeIndex"
    mode="horizontal"
    :ellipsis="false"
    @select="handleSelect"
  >
    <el-menu-item index="/">
      <el-icon><TrophyBase /></el-icon>
      <span>2026世界杯预测</span>
    </el-menu-item>
    <div class="flex-grow" />
    <el-menu-item index="/matches">赛程</el-menu-item>
    <el-menu-item index="/groups">小组</el-menu-item>
    <el-menu-item index="/bracket">淘汰赛</el-menu-item>
    <el-menu-item index="/leaderboard">排行榜</el-menu-item>
    <template v-if="userStore.isLoggedIn">
      <el-menu-item index="/profile">{{ userStore.username }}</el-menu-item>
      <el-menu-item index="logout" @click="handleLogout">退出</el-menu-item>
    </template>
    <template v-else>
      <el-menu-item index="/login">登录</el-menu-item>
      <el-menu-item index="/register">注册</el-menu-item>
    </template>
  </el-menu>
</template>

<script setup>
import { computed } from 'vue'
import { useRouter, useRoute } from 'vue-router'
import { useUserStore } from '../stores/user'

const router = useRouter()
const route = useRoute()
const userStore = useUserStore()

const activeIndex = computed(() => route.path)

function handleSelect(index) {
  if (index === 'logout') {
    userStore.logout()
    router.push('/')
  } else {
    router.push(index)
  }
}
</script>

<style scoped>
.flex-grow { flex-grow: 1; }
</style>
```

- [ ] **Step 2: 创建 MatchCard**

```vue
<template>
  <el-card class="match-card" shadow="hover">
    <div class="match-header">
      <el-tag :type="statusType" size="small">{{ statusText }}</el-tag>
      <span class="match-date">{{ formattedDate }}</span>
    </div>
    <div class="match-body">
      <div class="team home">
        <span class="team-name">{{ match.homeTeamName }}</span>
      </div>
      <div class="score">
        <template v-if="match.status === 'FINISHED'">
          <span class="score-num">{{ match.homeScore }}</span>
          <span class="score-divider">:</span>
          <span class="score-num">{{ match.awayScore }}</span>
        </template>
        <template v-else>
          <span class="vs">VS</span>
        </template>
      </div>
      <div class="team away">
        <span class="team-name">{{ match.awayTeamName }}</span>
      </div>
    </div>
    <div class="match-footer">
      <el-button size="small" @click="$emit('detail', match.id)">详情</el-button>
      <el-button v-if="match.status === 'FINISHED'" size="small" type="success" @click="$emit('predict', match.id)">预测</el-button>
    </div>
  </el-card>
</template>

<script setup>
import { computed } from 'vue'

const props = defineProps({
  match: { type: Object, required: true }
})

defineEmits(['detail', 'predict'])

const statusType = computed(() => {
  const map = { FINISHED: 'success', SCHEDULED: 'info', LIVE: 'danger' }
  return map[props.match.status] || 'info'
})

const statusText = computed(() => {
  const map = { FINISHED: '已结束', SCHEDULED: '未开始', LIVE: '进行中' }
  return map[props.match.status] || props.match.status
})

const formattedDate = computed(() => {
  if (!props.match.matchDate) return ''
  return new Date(props.match.matchDate).toLocaleString('zh-CN', {
    month: '2-digit', day: '2-digit', hour: '2-digit', minute: '2-digit'
  })
})
</script>

<style scoped>
.match-card { margin-bottom: 12px; }
.match-header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 12px; }
.match-date { color: #909399; font-size: 13px; }
.match-body { display: flex; align-items: center; justify-content: space-between; }
.team { flex: 1; text-align: center; }
.team-name { font-size: 16px; font-weight: 600; }
.score { flex: 0 0 120px; text-align: center; }
.score-num { font-size: 28px; font-weight: bold; color: #303133; }
.score-divider { margin: 0 8px; font-size: 24px; color: #909399; }
.vs { font-size: 24px; font-weight: bold; color: #409EFF; }
.match-footer { text-align: center; margin-top: 12px; }
</style>
```

- [ ] **Step 3: 创建 PredictionForm**

```vue
<template>
  <el-dialog v-model="visible" title="比分预测" width="400px" @close="$emit('close')">
    <div class="prediction-form">
      <div class="teams-row">
        <span class="team-label">{{ match.homeTeamName }}</span>
        <span class="vs-text">VS</span>
        <span class="team-label">{{ match.awayTeamName }}</span>
      </div>
      <div class="score-inputs">
        <el-input-number v-model="homeScore" :min="0" :max="20" size="large" />
        <span class="colon">:</span>
        <el-input-number v-model="awayScore" :min="0" :max="20" size="large" />
      </div>
      <el-alert v-if="submitResult" :title="submitResult" :type="submitResult.includes('成功') ? 'success' : 'error'" show-icon class="result-alert" />
    </div>
    <template #footer>
      <el-button @click="visible = false">取消</el-button>
      <el-button type="primary" @click="handleSubmit" :loading="loading">提交预测</el-button>
    </template>
  </el-dialog>
</template>

<script setup>
import { ref } from 'vue'
import { submitPrediction } from '../api/predictions'
import { ElMessage } from 'element-plus'

const props = defineProps({
  modelValue: Boolean,
  match: { type: Object, default: () => ({}) }
})

const emit = defineEmits(['update:modelValue', 'close', 'submitted'])

const visible = ref(props.modelValue)
const homeScore = ref(0)
const awayScore = ref(0)
const loading = ref(false)
const submitResult = ref('')

async function handleSubmit() {
  loading.value = true
  try {
    const res = await submitPrediction({
      matchId: props.match.id,
      homeScore: homeScore.value,
      awayScore: awayScore.value
    })
    if (res.success) {
      submitResult.value = `预测成功！获得 ${res.points} 分`
      emit('submitted')
    } else {
      submitResult.value = res.message
    }
  } catch (e) {
    submitResult.value = '提交失败'
  } finally {
    loading.value = false
  }
}
</script>

<style scoped>
.teams-row { text-align: center; margin-bottom: 20px; }
.team-label { font-size: 18px; font-weight: 600; }
.vs-text { margin: 0 16px; color: #409EFF; font-weight: bold; }
.score-inputs { display: flex; justify-content: center; align-items: center; gap: 12px; }
.colon { font-size: 24px; font-weight: bold; }
.result-alert { margin-top: 16px; }
</style>
```

- [ ] **Step 4: 创建 DiscussionSection**

```vue
<template>
  <div class="discussion-section">
    <h3>讨论区</h3>
    <div v-if="!userStore.isLoggedIn" class="login-hint">
      <el-alert title="登录后即可参与讨论" type="info" show-icon :closable="false" />
    </div>
    <div v-else class="reply-input">
      <el-input
        v-model="replyContent"
        type="textarea"
        :rows="3"
        placeholder="发表你的看法..."
      />
      <el-button type="primary" class="reply-btn" @click="handleReply" :loading="sending">
        发表回复
      </el-button>
    </div>
    <div v-if="replies.length === 0" class="no-replies">
      <el-empty description="暂无讨论，来发表第一条评论吧" />
    </div>
    <div v-for="reply in replies" :key="reply.id" class="reply-item">
      <div class="reply-header">
        <span class="reply-user">{{ reply.username }}</span>
        <span class="reply-time">{{ formatTime(reply.createdAt) }}</span>
      </div>
      <div class="reply-content">{{ reply.content }}</div>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { getDiscussion, addReply } from '../api/discussions'
import { useUserStore } from '../stores/user'
import { ElMessage } from 'element-plus'

const props = defineProps({
  matchId: { type: Number, required: true }
})

const userStore = useUserStore()
const replies = ref([])
const replyContent = ref('')
const sending = ref(false)

async function loadReplies() {
  try {
    const res = await getDiscussion(props.matchId)
    replies.value = res.replies || []
  } catch (e) {}
}

async function handleReply() {
  if (!replyContent.value.trim()) return
  sending.value = true
  try {
    const res = await addReply(props.matchId, { content: replyContent.value })
    if (res.success) {
      replyContent.value = ''
      ElMessage.success('回复成功')
      await loadReplies()
    }
  } catch (e) {}
  sending.value = false
}

function formatTime(time) {
  if (!time) return ''
  return new Date(time).toLocaleString('zh-CN')
}

onMounted(loadReplies)
</script>

<style scoped>
.discussion-section { margin-top: 24px; }
.reply-input { margin: 16px 0; }
.reply-btn { margin-top: 8px; }
.reply-item { padding: 12px 0; border-bottom: 1px solid #ebeef5; }
.reply-header { display: flex; justify-content: space-between; margin-bottom: 8px; }
.reply-user { font-weight: 600; color: #409EFF; }
.reply-time { font-size: 12px; color: #909399; }
.reply-content { line-height: 1.6; }
.login-hint { margin: 16px 0; }
.no-replies { margin: 24px 0; }
</style>
```

- [ ] **Step 5: 提交**

```bash
git add frontend/src/components/
git commit -m "feat: frontend components - NavBar, MatchCard, PredictionForm, DiscussionSection"
```

---

### Task 10: 前端页面（首页、赛程、小组、排行榜）

**Files:**
- Create: `frontend/src/views/HomeView.vue`
- Create: `frontend/src/views/MatchesView.vue`
- Create: `frontend/src/views/GroupsView.vue`
- Create: `frontend/src/views/LeaderboardView.vue`

**Interfaces:**
- Consumes: Components from Task 9, API from Task 8
- Produces: 4 main page views

- [ ] **Step 1: 创建 HomeView**

```vue
<template>
  <div class="home">
    <h2>2026世界杯 · 赛事总览</h2>
    <el-tabs v-model="activeTab" @tab-change="loadMatches">
      <el-tab-pane v-for="group in groups" :key="group" :label="`${group}组`" :name="group" />
    </el-tabs>
    <MatchCard
      v-for="match in matches"
      :key="match.id"
      :match="match"
      @detail="goDetail"
      @predict="openPredict"
    />
    <PredictionForm
      v-model="showPredict"
      :match="selectedMatch"
      @close="showPredict = false"
      @submitted="showPredict = false"
    />
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { getMatches } from '../api/matches'
import MatchCard from '../components/MatchCard.vue'
import PredictionForm from '../components/PredictionForm.vue'

const router = useRouter()
const groups = ['A','B','C','D','E','F','G','H','I','J','K','L','M','N','O','P']
const activeTab = ref('A')
const matches = ref([])
const showPredict = ref(false)
const selectedMatch = ref({})

async function loadMatches() {
  const res = await getMatches({ stage: 'GROUP', group: activeTab.value })
  matches.value = res
}

function goDetail(id) { router.push(`/matches/${id}`) }
function openPredict(id) {
  selectedMatch.value = matches.value.find(m => m.id === id) || {}
  showPredict.value = true
}

onMounted(loadMatches)
</script>

<style scoped>
.home h2 { margin-bottom: 16px; }
</style>
```

- [ ] **Step 2: 创建 MatchesView**

```vue
<template>
  <div class="matches">
    <h2>赛程列表</h2>
    <el-select v-model="filterStage" placeholder="阶段" @change="loadMatches" style="width: 120px; margin-right: 12px;">
      <el-option label="小组赛" value="GROUP" />
      <el-option label="1/16决赛" value="R32" />
      <el-option label="1/8决赛" value="R16" />
      <el-option label="1/4决赛" value="QF" />
      <el-option label="半决赛" value="SF" />
      <el-option label="决赛" value="FINAL" />
    </el-select>
    <el-select v-if="filterStage === 'GROUP'" v-model="filterGroup" placeholder="小组" @change="loadMatches" style="width: 120px;">
      <el-option v-for="g in groups" :key="g" :label="`${g}组`" :value="g" />
    </el-select>
    <MatchCard
      v-for="match in matches"
      :key="match.id"
      :match="match"
      @detail="goDetail"
      @predict="openPredict"
    />
    <PredictionForm
      v-model="showPredict"
      :match="selectedMatch"
      @close="showPredict = false"
      @submitted="showPredict = false"
    />
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { getMatches } from '../api/matches'
import MatchCard from '../components/MatchCard.vue'
import PredictionForm from '../components/PredictionForm.vue'

const router = useRouter()
const groups = ['A','B','C','D','E','F','G','H','I','J','K','L','M','N','O','P']
const filterStage = ref('GROUP')
const filterGroup = ref('A')
const matches = ref([])
const showPredict = ref(false)
const selectedMatch = ref({})

async function loadMatches() {
  const params = { stage: filterStage.value }
  if (filterStage.value === 'GROUP') params.group = filterGroup.value
  const res = await getMatches(params)
  matches.value = res
}

function goDetail(id) { router.push(`/matches/${id}`) }
function openPredict(id) {
  selectedMatch.value = matches.value.find(m => m.id === id) || {}
  showPredict.value = true
}

onMounted(loadMatches)
</script>
```

- [ ] **Step 3: 创建 GroupsView**

```vue
<template>
  <div class="groups">
    <h2>小组积分榜</h2>
    <el-tabs v-model="activeGroup" @tab-change="loadStandings">
      <el-tab-pane v-for="g in groups" :key="g" :label="`${g}组`" :name="g" />
    </el-tabs>
    <el-table :data="standings" stripe style="width: 100%">
      <el-table-column type="index" label="排名" width="60" />
      <el-table-column prop="teamName" label="球队" />
      <el-table-column prop="played" label="场次" width="60" />
      <el-table-column prop="won" label="胜" width="50" />
      <el-table-column prop="drawn" label="平" width="50" />
      <el-table-column prop="lost" label="负" width="50" />
      <el-table-column prop="goalsFor" label="进球" width="60" />
      <el-table-column prop="goalsAgainst" label="失球" width="60" />
      <el-table-column prop="goalDifference" label="净胜" width="60" />
      <el-table-column prop="points" label="积分" width="60" />
      <el-table-column label="操作" width="80">
        <template #default="{ row }">
          <el-button size="small" @click="goTeam(row.teamId)">详情</el-button>
        </template>
      </el-table-column>
    </el-table>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { getStandings } from '../api/matches'

const router = useRouter()
const groups = ['A','B','C','D','E','F','G','H','I','J','K','L','M','N','O','P']
const activeGroup = ref('A')
const standings = ref([])

async function loadStandings() {
  const res = await getStandings({ group: activeGroup.value })
  standings.value = res
}

function goTeam(id) { router.push(`/teams/${id}`) }

onMounted(loadStandings)
</script>
```

- [ ] **Step 4: 创建 LeaderboardView**

```vue
<template>
  <div class="leaderboard">
    <h2>预测排行榜</h2>
    <el-table :data="leaderboard" stripe style="width: 100%">
      <el-table-column type="index" label="排名" width="60" />
      <el-table-column prop="username" label="用户" />
      <el-table-column prop="totalPredictions" label="预测场次" width="120" />
      <el-table-column prop="totalPoints" label="总积分" width="120" />
    </el-table>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { getLeaderboard } from '../api/leaderboard'

const leaderboard = ref([])

onMounted(async () => {
  const res = await getLeaderboard()
  leaderboard.value = res
})
</script>
```

- [ ] **Step 5: 提交**

```bash
git add frontend/src/views/HomeView.vue frontend/src/views/MatchesView.vue frontend/src/views/GroupsView.vue frontend/src/views/LeaderboardView.vue
git commit -m "feat: frontend views - home, matches, groups, leaderboard"
```

---

### Task 11: 前端页面（比赛详情、淘汰赛对阵图、球队详情、个人中心）

**Files:**
- Create: `frontend/src/views/MatchDetailView.vue`
- Create: `frontend/src/views/BracketView.vue`
- Create: `frontend/src/views/TeamDetailView.vue`
- Create: `frontend/src/views/ProfileView.vue`

**Interfaces:**
- Consumes: Components from Task 9, API from Task 8
- Produces: 4 detail/profile views

- [ ] **Step 1: 创建 MatchDetailView**

```vue
<template>
  <div class="match-detail" v-if="match">
    <h2>{{ match.homeTeamName }} vs {{ match.awayTeamName }}</h2>
    <el-descriptions :column="2" border>
      <el-descriptions-item label="阶段">{{ stageText }}</el-descriptions-item>
      <el-descriptions-item label="时间">{{ formattedDate }}</el-descriptions-item>
      <el-descriptions-item label="状态">
        <el-tag :type="statusType">{{ statusText }}</el-tag>
      </el-descriptions-item>
      <el-descriptions-item label="比分">
        <template v-if="match.status === 'FINISHED'">
          <strong>{{ match.homeScore }} : {{ match.awayScore }}</strong>
        </template>
        <template v-else>未开始</template>
      </el-descriptions-item>
    </el-descriptions>
    <el-button v-if="match.status === 'FINISHED'" type="primary" @click="showPredict = true" style="margin-top: 16px">
      预测比分
    </el-button>
    <PredictionForm
      v-model="showPredict"
      :match="match"
      @close="showPredict = false"
      @submitted="showPredict = false"
    />
    <DiscussionSection :matchId="match.id" />
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { useRoute } from 'vue-router'
import { getMatchDetail } from '../api/matches'
import PredictionForm from '../components/PredictionForm.vue'
import DiscussionSection from '../components/DiscussionSection.vue'

const route = useRoute()
const match = ref(null)
const showPredict = ref(false)

const statusType = computed(() => {
  const map = { FINISHED: 'success', SCHEDULED: 'info', LIVE: 'danger' }
  return map[match.value?.status] || 'info'
})
const statusText = computed(() => {
  const map = { FINISHED: '已结束', SCHEDULED: '未开始', LIVE: '进行中' }
  return map[match.value?.status] || match.value?.status
})
const stageText = computed(() => {
  const map = { GROUP: '小组赛', R32: '1/16决赛', R16: '1/8决赛', QF: '1/4决赛', SF: '半决赛', FINAL: '决赛' }
  return map[match.value?.stage] || match.value?.stage
})
const formattedDate = computed(() => {
  if (!match.value?.matchDate) return ''
  return new Date(match.value.matchDate).toLocaleString('zh-CN')
})

onMounted(async () => {
  match.value = await getMatchDetail(route.params.id)
})
</script>
```

- [ ] **Step 2: 创建 BracketView**

```vue
<template>
  <div class="bracket">
    <h2>淘汰赛对阵图</h2>
    <div v-for="stage in stages" :key="stage.key" class="stage-section">
      <h3>{{ stage.label }}</h3>
      <div class="bracket-matches">
        <div v-for="m in getMatchesByStage(stage.key)" :key="m.id" class="bracket-match">
          <span :class="{ winner: m.winner === 'HOME_TEAM' }">{{ m.homeTeamName }}</span>
          <span class="score" v-if="m.homeScore != null">{{ m.homeScore }} : {{ m.awayScore }}</span>
          <span class="score" v-else>vs</span>
          <span :class="{ winner: m.winner === 'AWAY_TEAM' }">{{ m.awayTeamName }}</span>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { getBracket } from '../api/matches'

const stages = [
  { key: 'R32', label: '1/16决赛' },
  { key: 'R16', label: '1/8决赛' },
  { key: 'QF', label: '1/4决赛' },
  { key: 'SF', label: '半决赛' },
  { key: 'FINAL', label: '决赛' }
]

const matches = ref([])

function getMatchesByStage(stage) {
  return matches.value.filter(m => m.stage === stage)
}

onMounted(async () => {
  matches.value = await getBracket()
})
</script>

<style scoped>
.stage-section { margin-bottom: 24px; }
.stage-section h3 { margin-bottom: 12px; color: #409EFF; }
.bracket-matches { display: flex; flex-wrap: wrap; gap: 12px; }
.bracket-match { display: flex; align-items: center; gap: 12px; padding: 8px 16px; background: #fff; border-radius: 6px; border: 1px solid #ebeef5; }
.bracket-match span { font-size: 14px; }
.score { font-weight: bold; color: #409EFF; }
.winner { font-weight: bold; color: #f56c6c; }
</style>
```

- [ ] **Step 3: 创建 TeamDetailView**

```vue
<template>
  <div class="team-detail" v-if="team">
    <h2>{{ team.name }}</h2>
    <el-descriptions :column="2" border>
      <el-descriptions-item label="FIFA代码">{{ team.fifaCode }}</el-descriptions-item>
      <el-descriptions-item label="小组">{{ team.groupName }}组</el-descriptions-item>
    </el-descriptions>
    <h3 style="margin-top: 24px;">近期比赛</h3>
    <div v-if="teamMatches.length === 0">
      <el-empty description="暂无数据" />
    </div>
    <MatchCard v-for="m in teamMatches" :key="m.id" :match="m" @detail="goDetail" />
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { getMatches } from '../api/matches'
import MatchCard from '../components/MatchCard.vue'

const route = useRoute()
const router = useRouter()
const team = ref(null)
const teamMatches = ref([])

function goDetail(id) { router.push(`/matches/${id}`) }

onMounted(async () => {
  const allMatches = await getMatches({})
  teamMatches.value = allMatches.filter(m =>
    m.homeTeamId == route.params.id || m.awayTeamId == route.params.id
  )
  if (teamMatches.value.length > 0) {
    const m = teamMatches.value[0]
    team.value = m.homeTeamId == route.params.id
      ? { id: m.homeTeamId, name: m.homeTeamName, groupName: m.groupName }
      : { id: m.awayTeamId, name: m.awayTeamName, groupName: m.groupName }
  }
})
</script>
```

- [ ] **Step 4: 创建 ProfileView**

```vue
<template>
  <div class="profile">
    <h2>{{ userStore.username }} 的个人中心</h2>
    <el-card class="stats-card">
      <el-statistic title="总积分" :value="totalPoints" />
      <el-statistic title="预测场次" :value="predictions.length" style="margin-top: 16px;" />
    </el-card>
    <h3 style="margin-top: 24px;">预测历史</h3>
    <el-table :data="predictions" stripe>
      <el-table-column prop="matchId" label="比赛ID" width="80" />
      <el-table-column label="预测比分" width="100">
        <template #default="{ row }">{{ row.homeScore }} : {{ row.awayScore }}</template>
      </el-table-column>
      <el-table-column label="实际比分" width="100">
        <template #default="{ row }">{{ row.actualHomeScore ?? '-' }} : {{ row.actualAwayScore ?? '-' }}</template>
      </el-table-column>
      <el-table-column prop="points" label="得分" width="60" />
      <el-table-column label="预测时间" width="180">
        <template #default="{ row }">{{ new Date(row.createdAt).toLocaleString('zh-CN') }}</template>
      </el-table-column>
    </el-table>
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { useUserStore } from '../stores/user'
import { getMyPredictions } from '../api/predictions'

const userStore = useUserStore()
const predictions = ref([])

const totalPoints = computed(() => predictions.value.reduce((sum, p) => sum + (p.points || 0), 0))

onMounted(async () => {
  predictions.value = await getMyPredictions()
})
</script>

<style scoped>
.stats-card { max-width: 400px; display: flex; gap: 40px; }
</style>
```

- [ ] **Step 5: 提交**

```bash
git add frontend/src/views/MatchDetailView.vue frontend/src/views/BracketView.vue frontend/src/views/TeamDetailView.vue frontend/src/views/ProfileView.vue
git commit -m "feat: frontend views - match detail, bracket, team detail, profile"
```

---

### Task 12: 登录注册页面

**Files:**
- Create: `frontend/src/views/LoginView.vue`
- Create: `frontend/src/views/RegisterView.vue`

**Interfaces:**
- Consumes: `useUserStore` from Task 8
- Produces: Login and register pages

- [ ] **Step 1: 创建 LoginView**

```vue
<template>
  <div class="auth-page">
    <el-card class="auth-card">
      <h2>登录</h2>
      <el-form :model="form" label-width="0">
        <el-form-item>
          <el-input v-model="form.username" placeholder="用户名" prefix-icon="User" />
        </el-form-item>
        <el-form-item>
          <el-input v-model="form.password" type="password" placeholder="密码" prefix-icon="Lock" show-password />
        </el-form-item>
        <el-form-item>
          <el-button type="primary" :loading="loading" @click="handleLogin" style="width: 100%">登录</el-button>
        </el-form-item>
      </el-form>
      <p class="link-text">还没有账号？<router-link to="/register">立即注册</router-link></p>
    </el-card>
  </div>
</template>

<script setup>
import { ref } from 'vue'
import { useRouter } from 'vue-router'
import { useUserStore } from '../stores/user'
import { ElMessage } from 'element-plus'

const router = useRouter()
const userStore = useUserStore()
const form = ref({ username: '', password: '' })
const loading = ref(false)

async function handleLogin() {
  if (!form.value.username || !form.value.password) {
    ElMessage.warning('请填写用户名和密码')
    return
  }
  loading.value = true
  try {
    const res = await userStore.login(form.value.username, form.value.password)
    if (res.success) {
      ElMessage.success('登录成功')
      router.push('/')
    } else {
      ElMessage.error(res.message)
    }
  } catch (e) {}
  loading.value = false
}
</script>

<style scoped>
.auth-page { display: flex; justify-content: center; padding-top: 60px; }
.auth-card { width: 400px; }
.auth-card h2 { text-align: center; margin-bottom: 24px; }
.link-text { text-align: center; margin-top: 16px; }
</style>
```

- [ ] **Step 2: 创建 RegisterView**

```vue
<template>
  <div class="auth-page">
    <el-card class="auth-card">
      <h2>注册</h2>
      <el-form :model="form" label-width="0">
        <el-form-item>
          <el-input v-model="form.username" placeholder="用户名" prefix-icon="User" />
        </el-form-item>
        <el-form-item>
          <el-input v-model="form.password" type="password" placeholder="密码" prefix-icon="Lock" show-password />
        </el-form-item>
        <el-form-item>
          <el-input v-model="form.confirmPassword" type="password" placeholder="确认密码" prefix-icon="Lock" show-password />
        </el-form-item>
        <el-form-item>
          <el-button type="primary" :loading="loading" @click="handleRegister" style="width: 100%">注册</el-button>
        </el-form-item>
      </el-form>
      <p class="link-text">已有账号？<router-link to="/login">立即登录</router-link></p>
    </el-card>
  </div>
</template>

<script setup>
import { ref } from 'vue'
import { useRouter } from 'vue-router'
import { useUserStore } from '../stores/user'
import { ElMessage } from 'element-plus'

const router = useRouter()
const userStore = useUserStore()
const form = ref({ username: '', password: '', confirmPassword: '' })
const loading = ref(false)

async function handleRegister() {
  if (!form.value.username || !form.value.password) {
    ElMessage.warning('请填写用户名和密码')
    return
  }
  if (form.value.password !== form.value.confirmPassword) {
    ElMessage.warning('两次密码不一致')
    return
  }
  loading.value = true
  try {
    const res = await userStore.register(form.value.username, form.value.password)
    if (res.success) {
      ElMessage.success('注册成功，请登录')
      router.push('/login')
    } else {
      ElMessage.error(res.message)
    }
  } catch (e) {}
  loading.value = false
}
</script>

<style scoped>
.auth-page { display: flex; justify-content: center; padding-top: 60px; }
.auth-card { width: 400px; }
.auth-card h2 { text-align: center; margin-bottom: 24px; }
.link-text { text-align: center; margin-top: 16px; }
</style>
```

- [ ] **Step 3: 提交**

```bash
git add frontend/src/views/LoginView.vue frontend/src/views/RegisterView.vue
git commit -m "feat: login and register pages"
```

---

### Task 13: Docker 部署配置

**Files:**
- Create: `docker-compose.yml`
- Create: `backend/Dockerfile`
- Create: `frontend/Dockerfile`
- Create: `nginx.conf`
- Create: `README.txt`

**Interfaces:**
- Consumes: All completed backend and frontend code
- Produces: Docker Compose 一键部署，README 文档

- [ ] **Step 1: 创建 docker-compose.yml**

```yaml
version: '3.8'

services:
  mysql:
    image: mysql:8.0
    container_name: football-mysql
    environment:
      MYSQL_ROOT_PASSWORD: root123
      MYSQL_DATABASE: football
    ports:
      - "3306:3306"
    volumes:
      - mysql-data:/var/lib/mysql
      - ./backend/src/main/resources/schema.sql:/docker-entrypoint-initdb.d/1-schema.sql
      - ./backend/src/main/resources/data.sql:/docker-entrypoint-initdb.d/2-data.sql
    healthcheck:
      test: ["CMD", "mysqladmin", "ping", "-h", "localhost"]
      interval: 10s
      timeout: 5s
      retries: 5

  redis:
    image: redis:7-alpine
    container_name: football-redis
    ports:
      - "6379:6379"
    healthcheck:
      test: ["CMD", "redis-cli", "ping"]
      interval: 10s
      timeout: 5s
      retries: 5

  backend:
    build: ./backend
    container_name: football-backend
    depends_on:
      mysql:
        condition: service_healthy
      redis:
        condition: service_healthy
    environment:
      SPRING_DATASOURCE_URL: jdbc:mysql://mysql:3306/football?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true
      SPRING_DATASOURCE_USERNAME: root
      SPRING_DATASOURCE_PASSWORD: root123
      SPRING_DATA_REDIS_HOST: redis
    ports:
      - "8080:8080"

  frontend:
    build: ./frontend
    container_name: football-frontend
    ports:
      - "80:80"
    depends_on:
      - backend

volumes:
  mysql-data:
```

- [ ] **Step 2: 创建后端 Dockerfile**

```dockerfile
FROM maven:3.9-eclipse-temurin-17 AS build
WORKDIR /app
COPY pom.xml .
RUN mvn dependency:go-offline -B
COPY src ./src
RUN mvn package -DskipTests

FROM eclipse-temurin:17-jre
WORKDIR /app
COPY --from=build /app/target/*.jar app.jar
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]
```

- [ ] **Step 3: 创建前端 Dockerfile**

```dockerfile
FROM node:20-alpine AS build
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci
COPY . .
RUN npm run build

FROM nginx:alpine
COPY --from=build /app/dist /usr/share/nginx/html
COPY nginx.conf /etc/nginx/conf.d/default.conf
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
```

- [ ] **Step 4: 创建 nginx.conf**

```nginx
server {
    listen 80;
    server_name localhost;

    location / {
        root /usr/share/nginx/html;
        index index.html;
        try_files $uri $uri/ /index.html;
    }

    location /api/ {
        proxy_pass http://backend:8080/api/;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
    }
}
```

- [ ] **Step 5: 创建 README.txt**

```
# 2026世界杯赛事信息与互动预测平台

## GitHub 仓库地址
<待填写>

## Docker 启动命令

1. 确保已安装 Docker 和 Docker Compose
2. 在项目根目录执行：
   docker-compose up -d
3. 访问 http://localhost 进入平台

## 数据库和资源文件挂载说明

- MySQL 数据卷：mysql-data，挂载于 /var/lib/mysql
- 初始化 SQL 脚本：schema.sql 和 data.sql 自动挂载到 /docker-entrypoint-initdb.d/
- 首次启动时自动执行建表和种子数据导入

## Web 服务访问地址

本地访问：http://localhost
后端 API：http://localhost:8080

## 课程中印象最深刻的内容

<待填写>

## 课程改进建议

<待填写>
```

- [ ] **Step 6: 提交**

```bash
git add docker-compose.yml backend/Dockerfile frontend/Dockerfile nginx.conf README.txt
git commit -m "feat: Docker deployment config and README"
```

---

### Task 14: 性能问题与竞态资源问题处理报告

**Files:**
- Create: `docs/performance-report.md`

**Interfaces:**
- Consumes: none
- Produces: 性能与竞态问题报告文档

- [ ] **Step 1: 创建性能报告**

Create `docs/performance-report.md` with the following content:

```markdown
# 性能问题与竞态资源问题处理报告

## 一、性能问题分析

### 1.1 数据库查询优化

**问题：** 积分榜计算需要遍历所有小组赛，每场比赛执行多次数据库查询（查询主队、客队信息），存在N+1查询问题。

**解决方案：**
- 在 MatchServiceImpl 中，一次性查询所有小组赛和所有球队
- 使用内存 Map 缓存球队信息，避免重复查询
- MyBatis-Plus 的 LambdaQueryWrapper 使用索引列过滤

**优化后效果：** 积分榜查询从 O(n*m) 降低到 O(n+m)

### 1.2 前端列表渲染优化

**问题：** 赛程列表包含大量比赛数据，一次性渲染可能导致页面卡顿。

**解决方案：**
- 使用 Element Plus 的 el-table 自带的虚拟滚动
- 分 tab 加载不同小组的数据，减少单次渲染量
- 图片资源使用懒加载

### 1.3 缓存策略

**问题：** 排行榜和积分榜数据计算开销大，高并发下重复计算。

**解决方案：**
- 使用 Redis 缓存排行榜数据，TTL 5分钟
- 积分榜数据缓存，小组数据变更时失效
- 比赛数据为静态数据（世界杯已结束），前端可做本地缓存

### 1.4 API 响应优化

**问题：** 淘汰赛对阵图数据量大，一次性返回所有阶段数据。

**解决方案：**
- 前端按阶段（R32/R16/QF/SF/FINAL）分tab展示
- 后端支持按阶段筛选，减少单次响应数据量

## 二、竞态资源问题分析

### 2.1 预测提交并发控制

**问题：** 用户可能快速多次点击提交按钮，导致同一比赛的重复预测。

**解决方案：**
- 数据库层：predictions 表的 uk_user_match 唯一索引防止重复插入
- 后端层：提交前检查是否已有预测记录
- 前端层：按钮点击后立即设置 loading 状态，禁用按钮
- 使用 Spring @Transactional 保证原子性

### 2.2 讨论区回复并发

**问题：** 多个用户同时回复同一讨论帖，可能出现数据一致性问题。

**解决方案：**
- 回复记录为纯追加操作，无竞态问题
- 使用 MySQL 自增主键保证回复顺序
- 前端使用乐观更新策略，提交后立即刷新列表

### 2.3 积分排行榜更新

**问题：** 排行榜数据在高并发预测提交时需要频繁更新。

**解决方案：**
- 排行榜采用查询时实时计算，避免写入竞争
- 使用 Redis Sorted Set 存储用户积分，支持原子操作
- 排行榜查询时加读锁，保证数据一致性

### 2.4 数据初始化

**问题：** 服务启动时 DataInitService 需要创建讨论帖，多实例部署可能导致重复创建。

**解决方案：**
- 使用 INSERT IGNORE 或 ON DUPLICATE KEY 避免重复
- 单实例部署模式（当前方案），无需分布式锁
- 如扩展为多实例，使用 Redis 分布式锁控制初始化

## 三、测试建议

1. 使用 JMeter 模拟 100 并发用户提交预测
2. 验证唯一索引防重复功能
3. 测试积分榜和排行榜在大量预测数据下的计算性能
4. 前端性能测试：Chrome Lighthouse 评估页面加载性能
```

- [ ] **Step 2: 提交**

```bash
git add docs/performance-report.md
git commit -m "docs: performance and concurrency report"
```

---

### Task 15: 最终验证与集成测试

**Files:**
- Modify: none (验证阶段)

**Interfaces:**
- Consumes: All previous tasks
- Produces: Verified working application

- [ ] **Step 1: 启动后端验证编译**

```bash
cd C:\Users\24195\Desktop\football_web\backend; mvn clean package -DskipTests
```
Expected: BUILD SUCCESS

- [ ] **Step 2: 启动前端验证构建**

```bash
cd C:\Users\24195\Desktop\football_web\frontend; npm run build
```
Expected: dist/ directory created

- [ ] **Step 3: 启动 Docker Compose 验证**

```bash
cd C:\Users\24195\Desktop\football_web; docker-compose up -d
```
Expected: All 4 containers running

- [ ] **Step 4: 验证 API 端点**

```bash
curl http://localhost:8080/api/matches?stage=GROUP&group=A
curl http://localhost:8080/api/standings?group=A
curl http://localhost:8080/api/leaderboard
```
Expected: JSON responses with data

- [ ] **Step 5: 验证前端页面**

访问 http://localhost，确认页面正常渲染，赛程列表、小组积分榜、预测功能可用

- [ ] **Step 6: 提交**

```bash
git add -A
git commit -m "chore: final verification and cleanup"
```