package com.edu.dao;

import com.edu.entity.StudentCourse;
import java.util.List;

public interface StudentCourseDao {
    StudentCourse findById(Integer id);
    List<StudentCourse> findByStudentId(Integer studentId);
    List<StudentCourse> findByCourseId(Integer courseId);
    List<StudentCourse> findAll(StudentCourse sc);
    int insert(StudentCourse sc);
    int update(StudentCourse sc);
    int deleteById(Integer id);
    int countByCourseId(Integer courseId);
    StudentCourse findByStudentAndCourse(Integer studentId, Integer courseId);
    List<StudentCourse> findByTeacherId(Integer teacherId);
}
