package com.example.student.service;

import com.example.student.entity.User;

public interface UserService {
    User findByUsername(String username);
}