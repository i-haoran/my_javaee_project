package com.edu.service.impl;

import com.edu.dao.UserDao;
import com.edu.entity.User;
import com.edu.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.DigestUtils;
import java.util.List;

@Service
@Transactional
public class UserServiceImpl implements UserService {

    @Autowired
    private UserDao userDao;

    @Override
    public User login(String username, String password) {
        User user = userDao.findByUsername(username);
        String md5Pwd = DigestUtils.md5DigestAsHex(password.getBytes());
        if (user != null && user.getPassword().equals(md5Pwd) && user.getStatus() == 1) {
            return user;
        }
        return null;
    }

    @Override
    public List<User> findAll(User user) {
        return userDao.findAll(user);
    }

    @Override
    public User findById(Integer id) {
        return userDao.findById(id);
    }

    @Override
    public int insert(User user) {
        return userDao.insert(user);
    }

    @Override
    public int update(User user) {
        return userDao.update(user);
    }

    @Override
    public int deleteById(Integer id) {
        return userDao.deleteById(id);
    }
}
