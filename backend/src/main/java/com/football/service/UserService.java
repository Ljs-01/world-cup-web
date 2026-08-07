package com.football.service;

import com.football.dto.LoginRequest;
import com.football.dto.RegisterRequest;
import java.util.Map;

public interface UserService {
    Map<String, Object> register(RegisterRequest request);
    Map<String, Object> login(LoginRequest request);
}