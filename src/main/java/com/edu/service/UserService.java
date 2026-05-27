package com.edu.service;

import com.edu.entity.User;
import java.util.List;

public interface UserService {
    User login(String username, String password);
    List<User> findAll(User user);
    User findById(Integer id);
    int insert(User user);
    int update(User user);
    int deleteById(Integer id);
}
