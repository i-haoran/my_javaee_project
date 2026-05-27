package com.edu.dao;

import com.edu.entity.Course;
import java.util.List;

public interface CourseDao {
    Course findById(Integer id);
    Course findByCourseNo(String courseNo);
    List<Course> findAll(Course course);
    List<Course> findByStudentId(Integer studentId);
    List<Course> findAvailableCourses(Integer studentId);
    int insert(Course course);
    int update(Course course);
    int deleteById(Integer id);
}
