package com.edu.service;

import com.edu.entity.Student;
import java.util.List;

public interface StudentService {
    List<Student> findAll(Student student);
    Student findById(Integer id);
    Student findByStudentNo(String studentNo);
    Student findByName(String name);
    int insert(Student student);
    int update(Student student);
    int deleteById(Integer id);
}
