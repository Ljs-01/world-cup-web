# 2026世界杯赛事信息与互动预测平台 - 设计文档

## 概述

面向2026年美加墨世界杯（FIFA World Cup 2026）的赛事信息与互动预测平台，提供赛事浏览、比分预测、赛事讨论的完整体验。世界杯已于2026年7月19日结束，平台加载真实比赛数据，用户可进行预测并与真实结果自动比对，适合课程演示完整业务流程。

## 技术栈

| 层 | 技术 |
|---|---|
| 前端 | Vue 3 + Vite + Element Plus |
| 后端 | Spring Boot 3 + MyBatis-Plus |
| 数据库 | MySQL 8.0 |
| 缓存 | Redis（预测排行榜） |
| 部署 | Docker Compose（后端 + MySQL + Nginx + Redis） |
| 外部数据 | FIFA 公开数据接口 |

## 架构

```
┌─────────────┐    HTTP/REST    ┌──────────────┐    ┌─────────┐
│  Vue 3 SPA  │ ──────────────→ │ Spring Boot 3 │───→│  MySQL  │
│  (Nginx)    │ ←────────────── │    (8080)     │←───│  (3306) │
└─────────────┘                 └──────┬───────┘    └─────────┘
                                       │
                                       │ 启动时初始化
                                       ▼
                                ┌──────────────┐
                                │  FIFA 公开API │
                                └──────────────┘
```

## 世界杯赛制（2026）

- 48支球队，16个小组（A-P），每组3队
- 小组赛：每组前2名晋级淘汰赛（共32队）
- 淘汰赛：1/16决赛 → 1/8决赛 → 1/4决赛 → 半决赛 → 决赛
- 比赛时间：2026年6月11日 - 7月19日

## 模块划分

### 1. 赛事浏览模块

- 小组赛程：按小组展示，显示日期、主客队、开赛时间
- 淘汰赛对阵图：树形展示淘汰赛对阵
- 小组积分榜：胜/平/负/进球/失球/积分
- 球队详情：国旗、阵容、历史战绩
- 数据来源：FIFA公开API + 预置真实比赛结果数据

### 2. 比分预测模块

- 用户选择任意比赛提交预测（主队比分 : 客队比分）
- 提交后自动与真实结果比对，即时显示得分
- 同时自动计算胜平负预测结果
- 计分规则：猜中胜平负 +1分，猜中具体比分 +3分（叠加共+4分）
- 淘汰赛阶段预测以常规时间比分为准
- 排行榜：按积分排序

### 3. 赛事讨论模块

- 每场比赛创建时自动生成讨论帖
- 所有比赛已结束，讨论帖以赛后复盘分析为主
- 回帖：纯文本，按时间倒序

### 4. 用户系统

- 注册：用户名 + 密码
- 登录：JWT Token，7天有效期
- 个人中心：预测历史、积分统计、准确率

### 5. 数据初始化

- 系统启动时通过FIFA API拉取2026世界杯球队、赛程和比赛结果
- 数据一次性加载到MySQL，无需定时更新
- 如API不可用，使用预置的SQL种子数据兜底

## 数据模型

```sql
teams (id, name, fifa_code, flag_url, group_name)
matches (id, home_team_id, away_team_id, stage, group_name,
         match_date, status, home_score, away_score, winner)
users (id, username, password, created_at)
predictions (id, user_id, match_id, home_score, away_score,
             predicted_result, points, created_at)
discussions (id, match_id, title, created_at)
replies (id, discussion_id, user_id, content, created_at)
```

## API 设计

| 方法 | 路径 | 说明 |
|---|---|---|
| GET | `/api/matches?stage=GROUP&group=A` | 赛程列表（按阶段/小组筛选） |
| GET | `/api/matches/{id}` | 比赛详情 |
| GET | `/api/groups` | 所有小组信息 |
| GET | `/api/standings?group=A` | 小组积分榜 |
| GET | `/api/teams/{id}` | 球队详情 |
| GET | `/api/bracket` | 淘汰赛对阵图 |
| POST | `/api/predictions` | 提交预测 |
| GET | `/api/predictions/mine` | 我的预测 |
| GET | `/api/leaderboard` | 预测排行榜 |
| GET | `/api/discussions/{matchId}` | 讨论帖+回复 |
| POST | `/api/discussions/{matchId}/replies` | 发表回帖 |
| POST | `/api/auth/register` | 注册 |
| POST | `/api/auth/login` | 登录 |

## 前端页面

| 路径 | 页面 | 说明 |
|---|---|---|
| `/` | 首页 | 小组赛程总览，快速预测入口 |
| `/matches` | 赛程列表 | 按小组/阶段筛选 |
| `/matches/:id` | 比赛详情 | 预测入口、讨论区 |
| `/groups` | 小组一览 | 16个小组，积分榜 |
| `/bracket` | 淘汰赛对阵图 | 树形展示 |
| `/teams/:id` | 球队详情 | 国旗、阵容 |
| `/leaderboard` | 预测排行榜 | 按积分排序 |
| `/login` | 登录 | 用户名+密码 |
| `/register` | 注册 | 用户名+密码 |
| `/profile` | 个人中心 | 预测历史、积分 |

## 部署

- Docker Compose 一键启动
- 服务：spring-boot-app + mysql + nginx + redis
- 数据库和数据文件通过 volume 挂载持久化
- 无公网部署要求，本地Docker即可