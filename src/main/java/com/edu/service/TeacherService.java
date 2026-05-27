package com.edu.service;

import com.edu.entity.Teacher;
import java.util.List;

public interface TeacherService {
    List<Teacher> findAll(Teacher teacher);
    Teacher findById(Integer id);
    Teacher findByTeacherNo(String teacherNo);
    Teacher findByName(String name);
    int insert(Teacher teacher);
    int update(Teacher teacher);
    int deleteById(Integer id);
}
