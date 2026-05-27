package com.edu.service.impl;

import com.edu.dao.CourseDao;
import com.edu.entity.Course;
import com.edu.service.CourseService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import java.util.List;

@Service
@Transactional
public class CourseServiceImpl implements CourseService {

    @Autowired
    private CourseDao courseDao;

    @Override
    public List<Course> findAll(Course course) {
        return courseDao.findAll(course);
    }

    @Override
    public Course findById(Integer id) {
        return courseDao.findById(id);
    }

    @Override
    public Course findByCourseNo(String courseNo) {
        return courseDao.findByCourseNo(courseNo);
    }

    @Override
    public List<Course> findByStudentId(Integer studentId) {
        return courseDao.findByStudentId(studentId);
    }

    @Override
    public List<Course> findAvailableCourses(Integer studentId) {
        return courseDao.findAvailableCourses(studentId);
    }

    @Override
    public int insert(Course course) {
        return courseDao.insert(course);
    }

    @Override
    public int update(Course course) {
        return courseDao.update(course);
    }

    @Override
    public int deleteById(Integer id) {
        return courseDao.deleteById(id);
    }
}
