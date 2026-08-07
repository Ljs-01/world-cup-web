### Task 15: 鏈€缁堥獙璇佷笌闆嗘垚娴嬭瘯

**Files:**
- Modify: none (楠岃瘉闃舵)

**Interfaces:**
- Consumes: All previous tasks
- Produces: Verified working application

- [ ] **Step 1: 鍚姩鍚庣楠岃瘉缂栬瘧**

```bash
cd C:\Users\24195\Desktop\football_web\backend; mvn clean package -DskipTests
```
Expected: BUILD SUCCESS

- [ ] **Step 2: 鍚姩鍓嶇楠岃瘉鏋勫缓**

```bash
cd C:\Users\24195\Desktop\football_web\frontend; npm run build
```
Expected: dist/ directory created

- [ ] **Step 3: 鍚姩 Docker Compose 楠岃瘉**

```bash
cd C:\Users\24195\Desktop\football_web; docker-compose up -d
```
Expected: All 4 containers running

- [ ] **Step 4: 楠岃瘉 API 绔偣**

```bash
curl http://localhost:8080/api/matches?stage=GROUP&group=A
curl http://localhost:8080/api/standings?group=A
curl http://localhost:8080/api/leaderboard
```
Expected: JSON responses with data

- [ ] **Step 5: 楠岃瘉鍓嶇椤甸潰**

璁块棶 http://localhost锛岀‘璁ら〉闈㈡甯告覆鏌擄紝璧涚▼鍒楄〃銆佸皬缁勭Н鍒嗘銆侀娴嬪姛鑳藉彲鐢?
- [ ] **Step 6: 鎻愪氦**

```bash
git add -A
git commit -m "chore: final verification and cleanup"
```
