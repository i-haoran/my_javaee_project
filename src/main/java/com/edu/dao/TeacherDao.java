package com.edu.dao;

import com.edu.entity.Teacher;
import java.util.List;

public interface TeacherDao {
    Teacher findById(Integer id);
    Teacher findByTeacherNo(String teacherNo);
    Teacher findByName(String name);
    List<Teacher> findAll(Teacher teacher);
    int insert(Teacher teacher);
    int update(Teacher teacher);
    int deleteById(Integer id);
}
