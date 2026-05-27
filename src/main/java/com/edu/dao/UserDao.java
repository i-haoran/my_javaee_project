package com.edu.dao;

import com.edu.entity.User;
import org.apache.ibatis.annotations.Param;
import java.util.List;

public interface UserDao {
    User findByUsername(String username);
    User findById(Integer id);
    List<User> findAll(User user);
    int insert(User user);
    int update(User user);
    int deleteById(Integer id);
    int countByUsername(@Param("username") String username, @Param("id") Integer id);
}
