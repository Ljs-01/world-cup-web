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