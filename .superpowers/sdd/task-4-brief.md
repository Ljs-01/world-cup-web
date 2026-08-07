### Task 4: DTO涓庡伐鍏风被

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

- [ ] **Step 1: 鍒涘缓璇锋眰 DTO**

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

- [ ] **Step 2: 鍒涘缓鍝嶅簲 VO**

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

- [ ] **Step 3: 鍒涘缓 JwtUtil**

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

- [ ] **Step 4: 鍒涘缓 PasswordUtil**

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

- [ ] **Step 5: 鎻愪氦**

```bash
git add backend/src/main/java/com/football/dto/ backend/src/main/java/com/football/util/
git commit -m "feat: DTOs, JWT and password utilities"
```

---


