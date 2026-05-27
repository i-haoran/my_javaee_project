package com.edu.service;

import com.edu.entity.StudentCourse;
import java.util.List;

public interface StudentCourseService {
    List<StudentCourse> findAll(StudentCourse sc);
    StudentCourse findById(Integer id);
    List<StudentCourse> findByStudentId(Integer studentId);
    List<StudentCourse> findByCourseId(Integer courseId);
    int selectCourse(Integer studentId, Integer courseId, String semester);
    int dropCourse(Integer id);
    int enterScore(Integer id, Double score);
    int countByCourseId(Integer courseId);
    List<StudentCourse> findByTeacherId(Integer teacherId);
}
