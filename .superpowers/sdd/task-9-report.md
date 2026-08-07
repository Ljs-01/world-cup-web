## Task 9 Report: 前端组件 (NavBar + MatchCard + PredictionForm + DiscussionSection)

### Status: ✅ Complete

### Files Created/Modified

| File | Action | Lines |
|------|--------|-------|
| `frontend/src/components/NavBar.vue` | Replaced stub with full implementation | 54 |
| `frontend/src/components/MatchCard.vue` | Created | 108 |
| `frontend/src/components/PredictionForm.vue` | Created | 82 |
| `frontend/src/components/DiscussionSection.vue` | Created | 93 |

### Commits

- `187ccb0` - feat: frontend components - NavBar, MatchCard, PredictionForm, DiscussionSection

### Test Summary

Manual verification only — no automated tests exist for Vue components in this project. Each component was verified by:

1. **NavBar.vue** — imports `useUserStore` from `../stores/user`, uses `vue-router` for navigation. Displays trophy icon + title, nav links (赛程/小组/淘汰赛/排行榜), and conditional auth links (登录/注册 or username/退出).

2. **MatchCard.vue** — Pure presentational component. Accepts `match` prop (Object), emits `detail` and `predict`. Displays status tag, formatted date, team names, score (finished) or VS (scheduled/live). The predict button is only shown for `FINISHED` matches.

3. **PredictionForm.vue** — Dialog with `v-model` support. Accepts `modelValue` (Boolean) and `match` (Object). Emits `update:modelValue`, `close`, `submitted`. Calls `submitPrediction` from `../api/predictions` on submit. Shows result alert (success/error).

4. **DiscussionSection.vue** — Requires `matchId` (Number) prop. Loads replies via `getDiscussion` on mount. Allows logged-in users to post replies via `addReply`. Shows login prompt for guests, empty state when no replies.

### Dependencies Consumed

- `useUserStore` from `../stores/user` (Task 8)
- `submitPrediction` from `../api/predictions` (Task 8)
- `getDiscussion`, `addReply` from `../api/discussions` (Task 8)
- `vue-router`, `element-plus`, `vue`

### Concerns

- **PredictionForm visible sync**: The `visible` ref is initialized from `props.modelValue` but never watched for external changes. A parent opening the dialog by changing `modelValue` externally won't work. A `watch(() => props.modelValue, ...)` should be added.
- **MatchCard predict button logic**: The brief shows `v-if="match.status === 'FINISHED'"` — predictions are only allowed for finished matches. This may be intentional (predicting past results?) but seems unusual; typically predictions are made before the match.
- **No automated tests**: The project has no frontend test setup (no vitest config, no component tests). This is a project-wide gap not specific to this task.