package com.edu.service.impl;

import com.edu.dao.TeacherDao;
import com.edu.entity.Teacher;
import com.edu.service.TeacherService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import java.util.List;

@Service
@Transactional
public class TeacherServiceImpl implements TeacherService {

    @Autowired
    private TeacherDao teacherDao;

    @Override
    public List<Teacher> findAll(Teacher teacher) {
        return teacherDao.findAll(teacher);
    }

    @Override
    public Teacher findById(Integer id) {
        return teacherDao.findById(id);
    }

    @Override
    public Teacher findByTeacherNo(String teacherNo) {
        return teacherDao.findByTeacherNo(teacherNo);
    }

    @Override
    public Teacher findByName(String name) {
        return teacherDao.findByName(name);
    }

    @Override
    public int insert(Teacher teacher) {
        return teacherDao.insert(teacher);
    }

    @Override
    public int update(Teacher teacher) {
        return teacherDao.update(teacher);
    }

    @Override
    public int deleteById(Integer id) {
        return teacherDao.deleteById(id);
    }
}
