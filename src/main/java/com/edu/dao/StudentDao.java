package com.edu.dao;

import com.edu.entity.Student;
import java.util.List;

public interface StudentDao {
    Student findById(Integer id);
    Student findByStudentNo(String studentNo);
    Student findByName(String name);
    List<Student> findAll(Student student);
    int insert(Student student);
    int update(Student student);
    int deleteById(Integer id);
}
