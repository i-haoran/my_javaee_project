package com.edu.controller;

import com.edu.entity.Course;
import com.edu.entity.Teacher;
import com.edu.entity.User;
import com.edu.service.CourseService;
import com.edu.service.StudentCourseService;
import com.edu.service.TeacherService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import javax.servlet.http.HttpSession;
import java.time.Year;

@Controller
@RequestMapping("/course")
public class CourseController {

    @Autowired
    private CourseService courseService;

    @Autowired
    private StudentCourseService studentCourseService;

    @Autowired
    private TeacherService teacherService;

    @GetMapping("/list")
    public String list(Course course, HttpSession session, Model model) {
        User user = (User) session.getAttribute("user");
        if ("TEACHER".equals(user.getRole())) {
            Teacher teacher = teacherService.findByName(user.getRealName());
            if (teacher != null) {
                course.setTeacherId(teacher.getId());
            }
        }
        model.addAttribute("list", courseService.findAll(course));
        return "course/list";
    }

    @GetMapping("/add")
    public String add(HttpSession session) {
        User user = (User) session.getAttribute("user");
        if (!"ADMIN".equals(user.getRole())) return "redirect:/course/list";
        return "course/add";
    }

    @PostMapping("/add")
    public String add(Course course, HttpSession session) {
        User user = (User) session.getAttribute("user");
        if (!"ADMIN".equals(user.getRole())) return "redirect:/course/list";
        courseService.insert(course);
        return "redirect:/course/list";
    }

    @GetMapping("/edit/{id}")
    public String edit(@PathVariable Integer id, HttpSession session, Model model) {
        User user = (User) session.getAttribute("user");
        if (!"ADMIN".equals(user.getRole())) return "redirect:/course/list";
        model.addAttribute("course", courseService.findById(id));
        return "course/edit";
    }

    @PostMapping("/edit")
    public String edit(Course course, HttpSession session) {
        User user = (User) session.getAttribute("user");
        if (!"ADMIN".equals(user.getRole())) return "redirect:/course/list";
        courseService.update(course);
        return "redirect:/course/list";
    }

    @GetMapping("/delete/{id}")
    public String delete(@PathVariable Integer id, HttpSession session) {
        User user = (User) session.getAttribute("user");
        if (!"ADMIN".equals(user.getRole())) return "redirect:/course/list";
        courseService.deleteById(id);
        return "redirect:/course/list";
    }

    @GetMapping("/select/list")
    public String selectList(HttpSession session, Model model) {
        User user = (User) session.getAttribute("user");
        model.addAttribute("list", courseService.findAvailableCourses(user.getId()));
        return "course/select";
    }

    @GetMapping("/select/{courseId}")
    public String selectCourse(@PathVariable Integer courseId, HttpSession session, RedirectAttributes ra) {
        User user = (User) session.getAttribute("user");
        String semester = Year.now().getValue() + "-" + (Year.now().getValue() + 1) + "-1";
        int result = studentCourseService.selectCourse(user.getId(), courseId, semester);
        if (result == -1) {
            ra.addAttribute("message", "该课程已选，请勿重复选课");
        } else if (result == -2) {
            ra.addAttribute("message", "选课人数已满");
        } else if (result > 0) {
            ra.addAttribute("message", "选课成功！");
        }
        return "redirect:/course/select/list";
    }
}

