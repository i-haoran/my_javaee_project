package com.edu.service.impl;

import com.edu.dao.CourseDao;
import com.edu.dao.StudentCourseDao;
import com.edu.dao.StudentDao;
import com.edu.entity.Course;
import com.edu.entity.Student;
import com.edu.entity.StudentCourse;
import com.edu.service.StudentCourseService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import java.util.Date;
import java.util.List;

@Service
@Transactional
public class StudentCourseServiceImpl implements StudentCourseService {

    @Autowired
    private StudentCourseDao studentCourseDao;

    @Autowired
    private StudentDao studentDao;

    @Autowired
    private CourseDao courseDao;

    @Override
    public List<StudentCourse> findAll(StudentCourse sc) {
        return studentCourseDao.findAll(sc);
    }

    @Override
    public StudentCourse findById(Integer id) {
        return studentCourseDao.findById(id);
    }

    @Override
    public List<StudentCourse> findByStudentId(Integer studentId) {
        return studentCourseDao.findByStudentId(studentId);
    }

    @Override
    public List<StudentCourse> findByCourseId(Integer courseId) {
        return studentCourseDao.findByCourseId(courseId);
    }

    @Override
    public int selectCourse(Integer studentId, Integer courseId, String semester) {
        StudentCourse existing = studentCourseDao.findByStudentAndCourse(studentId, courseId);
        if (existing != null) {
            if ("退选".equals(existing.getStatus())) {
                existing.setStatus("已选");
                existing.setScore(null);
                existing.setSemester(semester);
                existing.setCreateTime(new Date());
                return studentCourseDao.update(existing);
            }
            return -1;
        }
        int count = studentCourseDao.countByCourseId(courseId);
        Course course = courseDao.findById(courseId);
        if (course != null && course.getMaxStudents() != null && count >= course.getMaxStudents()) {
            return -2;
        }
        Student student = studentDao.findById(studentId);
        StudentCourse sc = new StudentCourse();
        sc.setStudentId(studentId);
        sc.setStudentNo(student.getStudentNo());
        sc.setStudentName(student.getName());
        sc.setCourseId(courseId);
        sc.setCourseNo(course.getCourseNo());
        sc.setCourseName(course.getName());
        sc.setSemester(semester);
        sc.setStatus("已选");
        sc.setCreateTime(new Date());
        return studentCourseDao.insert(sc);
    }

    @Override
    public int dropCourse(Integer id) {
        StudentCourse sc = studentCourseDao.findById(id);
        if (sc != null) {
            sc.setStatus("退选");
            return studentCourseDao.update(sc);
        }
        return 0;
    }

    @Override
    public int enterScore(Integer id, Double score) {
        StudentCourse sc = studentCourseDao.findById(id);
        if (sc != null) {
            sc.setScore(score);
            sc.setStatus("已修");
            return studentCourseDao.update(sc);
        }
        return 0;
    }

    @Override
    public int countByCourseId(Integer courseId) {
        return studentCourseDao.countByCourseId(courseId);
    }

    @Override
    public List<StudentCourse> findByTeacherId(Integer teacherId) {
        return studentCourseDao.findByTeacherId(teacherId);
    }
}
