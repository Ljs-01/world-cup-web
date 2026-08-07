## Task 5 Report: 安全配置与JWT过滤器

### Status: COMPLETE

### Files Created
| File | Path |
|------|------|
| JwtAuthenticationFilter | `backend/src/main/java/com/football/config/JwtAuthenticationFilter.java` |
| SecurityConfig | `backend/src/main/java/com/football/config/SecurityConfig.java` |
| CorsConfig | `backend/src/main/java/com/football/config/CorsConfig.java` |

### Commit
- `857f96b` - feat: security config with JWT filter and CORS

### Compilation
- `mvn compile` - BUILD SUCCESS (26 source files)

### Implementation Summary
- **JwtAuthenticationFilter**: Extends `OncePerRequestFilter`, extracts Bearer token from Authorization header, validates via `JwtUtil`, and sets `SecurityContextHolder` authentication with username principal.
- **SecurityConfig**: Disables CSRF, sets stateless session management, permits all public API endpoints (auth, matches, teams, groups, standings, bracket, discussions, leaderboard), requires authentication for all other requests, and registers the JWT filter before `UsernamePasswordAuthenticationFilter`.
- **CorsConfig**: Allows all origins, standard HTTP methods, all headers, and credentials.

### Concerns
- None. Compilation passes cleanly.