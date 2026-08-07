### Task 13: Docker 閮ㄧ讲閰嶇疆

**Files:**
- Create: `docker-compose.yml`
- Create: `backend/Dockerfile`
- Create: `frontend/Dockerfile`
- Create: `nginx.conf`
- Create: `README.txt`

**Interfaces:**
- Consumes: All completed backend and frontend code
- Produces: Docker Compose 涓€閿儴缃诧紝README 鏂囨。

- [ ] **Step 1: 鍒涘缓 docker-compose.yml**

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

- [ ] **Step 2: 鍒涘缓鍚庣 Dockerfile**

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

- [ ] **Step 3: 鍒涘缓鍓嶇 Dockerfile**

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

- [ ] **Step 4: 鍒涘缓 nginx.conf**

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

- [ ] **Step 5: 鍒涘缓 README.txt**

```
# 2026涓栫晫鏉禌浜嬩俊鎭笌浜掑姩棰勬祴骞冲彴

## GitHub 浠撳簱鍦板潃
<寰呭～鍐?

## Docker 鍚姩鍛戒护

1. 纭繚宸插畨瑁?Docker 鍜?Docker Compose
2. 鍦ㄩ」鐩牴鐩綍鎵ц锛?   docker-compose up -d
3. 璁块棶 http://localhost 杩涘叆骞冲彴

## 鏁版嵁搴撳拰璧勬簮鏂囦欢鎸傝浇璇存槑

- MySQL 鏁版嵁鍗凤細mysql-data锛屾寕杞戒簬 /var/lib/mysql
- 鍒濆鍖?SQL 鑴氭湰锛歴chema.sql 鍜?data.sql 鑷姩鎸傝浇鍒?/docker-entrypoint-initdb.d/
- 棣栨鍚姩鏃惰嚜鍔ㄦ墽琛屽缓琛ㄥ拰绉嶅瓙鏁版嵁瀵煎叆

## Web 鏈嶅姟璁块棶鍦板潃

鏈湴璁块棶锛歨ttp://localhost
鍚庣 API锛歨ttp://localhost:8080

## 璇剧▼涓嵃璞℃渶娣卞埢鐨勫唴瀹?
<寰呭～鍐?

## 璇剧▼鏀硅繘寤鸿

<寰呭～鍐?
```

- [ ] **Step 6: 鎻愪氦**

```bash
git add docker-compose.yml backend/Dockerfile frontend/Dockerfile nginx.conf README.txt
git commit -m "feat: Docker deployment config and README"
```

---


