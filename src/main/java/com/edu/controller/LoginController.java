package com.edu.controller;

import com.edu.entity.User;
import com.edu.service.*;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import javax.servlet.http.HttpSession;

@Controller
public class LoginController {

    @Autowired
    private UserService userService;

    @Autowired
    private StudentService studentService;

    @Autowired
    private TeacherService teacherService;

    @Autowired
    private CourseService courseService;

    @Autowired
    private DepartmentService deptService;

    @GetMapping({"/login", "/"})
    public String login() {
        return "login";
    }

    @PostMapping("/user/login")
    public String doLogin(@RequestParam String username,
                          @RequestParam String password,
                          HttpSession session,
                          org.springframework.ui.Model model) {
        User user = userService.login(username, password);
        if (user != null) {
            session.setAttribute("user", user);
            return "redirect:/index";
        }
        model.addAttribute("error", "用户名或密码错误，请重试");
        return "login";
    }

    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/login";
    }

    @GetMapping("/index")
    public String index(HttpSession session, Model model) {
        User user = (User) session.getAttribute("user");
        if (user == null) return "login";

        if ("ADMIN".equals(user.getRole())) {
            model.addAttribute("studentCount", studentService.findAll(null).size());
            model.addAttribute("teacherCount", teacherService.findAll(null).size());
            model.addAttribute("courseCount", courseService.findAll(null).size());
            model.addAttribute("deptCount", deptService.findAll(null).size());
        }
        return "index";
    }
}
