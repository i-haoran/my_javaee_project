package com.edu.controller;

import com.edu.entity.StudentCourse;
import com.edu.entity.Teacher;
import com.edu.entity.User;
import com.edu.service.StudentCourseService;
import com.edu.service.TeacherService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpSession;

@Controller
@RequestMapping("/sc")
public class StudentCourseController {

    @Autowired
    private StudentCourseService scService;

    @Autowired
    private TeacherService teacherService;

    @GetMapping("/list")
    public String list(StudentCourse sc, HttpSession session, Model model) {
        User user = (User) session.getAttribute("user");
        if ("TEACHER".equals(user.getRole())) {
            Teacher teacher = teacherService.findByName(user.getRealName());
            if (teacher != null) {
                model.addAttribute("list", scService.findByTeacherId(teacher.getId()));
                return "sc/list";
            }
        }
        model.addAttribute("list", scService.findAll(sc));
        return "sc/list";
    }

    @GetMapping("/course/{courseId}")
    public String findByCourseId(@PathVariable Integer courseId, HttpSession session, Model model) {
        User user = (User) session.getAttribute("user");
        if ("TEACHER".equals(user.getRole())) {
            Teacher teacher = teacherService.findByName(user.getRealName());
            if (teacher != null) {
                model.addAttribute("teacherId", teacher.getId());
            }
        }
        model.addAttribute("list", scService.findByCourseId(courseId));
        return "sc/course";
    }

    @PostMapping("/score")
    public String enterScore(@RequestParam Integer id, @RequestParam Double score, @RequestParam(required = false) Integer courseId, HttpSession session) {
        User user = (User) session.getAttribute("user");
        if (!"ADMIN".equals(user.getRole()) && !"TEACHER".equals(user.getRole())) {
            return "redirect:/sc/list";
        }
        scService.enterScore(id, score);
        if (courseId != null) {
            return "redirect:/sc/course/" + courseId;
        }
        return "redirect:/sc/list";
    }

    @GetMapping("/my")
    public String myCourses(HttpSession session, Model model) {
        User user = (User) session.getAttribute("user");
        model.addAttribute("list", scService.findByStudentId(user.getId()));
        return "sc/my";
    }

    @GetMapping("/drop/{id}")
    public String dropCourse(@PathVariable Integer id) {
        scService.dropCourse(id);
        return "redirect:/sc/my";
    }

    @GetMapping("/grade")
    public String grade(HttpSession session, Model model) {
        User user = (User) session.getAttribute("user");
        model.addAttribute("list", scService.findByStudentId(user.getId()));
        return "sc/grade";
    }
}

