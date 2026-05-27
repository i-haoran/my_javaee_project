package com.edu.controller;

import com.edu.entity.Student;
import com.edu.entity.Teacher;
import com.edu.entity.User;
import com.edu.service.StudentService;
import com.edu.service.TeacherService;
import com.edu.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.util.DigestUtils;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpSession;

@Controller
@RequestMapping("/user")
public class UserController {

    @Autowired
    private UserService userService;

    @Autowired
    private StudentService studentService;

    @Autowired
    private TeacherService teacherService;

    @GetMapping("/list")
    public String list(User user, Model model) {
        model.addAttribute("list", userService.findAll(user));
        return "user/list";
    }

    @GetMapping("/add")
    public String add() {
        return "user/add";
    }

    @PostMapping("/add")
    public String add(User user) {
        user.setPassword(DigestUtils.md5DigestAsHex(user.getPassword().getBytes()));
        userService.insert(user);
        return "redirect:/user/list";
    }

    @GetMapping("/edit/{id}")
    public String edit(@PathVariable Integer id, Model model) {
        model.addAttribute("user", userService.findById(id));
        return "user/edit";
    }

    @PostMapping("/edit")
    public String edit(User user) {
        userService.update(user);
        return "redirect:/user/list";
    }

    @GetMapping("/delete/{id}")
    public String delete(@PathVariable Integer id) {
        userService.deleteById(id);
        return "redirect:/user/list";
    }

    @GetMapping("/password")
    public String password() {
        return "user/password";
    }

    @PostMapping("/password")
    public String changePassword(@RequestParam String oldPassword,
                                 @RequestParam String newPassword,
                                 HttpSession session) {
        User sessionUser = (User) session.getAttribute("user");
        User user = userService.findById(sessionUser.getId());
        if (user.getPassword().equals(DigestUtils.md5DigestAsHex(oldPassword.getBytes()))) {
            user.setPassword(DigestUtils.md5DigestAsHex(newPassword.getBytes()));
            userService.update(user);
        }
        return "redirect:/logout";
    }

    @GetMapping("/profile")
    public String profile(HttpSession session, Model model) {
        User user = (User) session.getAttribute("user");
        model.addAttribute("userInfo", user);
        if ("STUDENT".equals(user.getRole())) {
            Student student = studentService.findByName(user.getRealName());
            model.addAttribute("detail", student);
        } else if ("TEACHER".equals(user.getRole())) {
            Teacher teacher = teacherService.findByName(user.getRealName());
            model.addAttribute("detail", teacher);
        }
        return "user/profile";
    }

    @PostMapping("/profile")
    public String updateProfile(@RequestParam(required = false) String phone,
                                @RequestParam(required = false) String email,
                                @RequestParam(required = false) String address,
                                @RequestParam(required = false) String gender,
                                @RequestParam(required = false) Integer age,
                                HttpSession session) {
        User user = (User) session.getAttribute("user");
        if ("STUDENT".equals(user.getRole())) {
            Student student = studentService.findByName(user.getRealName());
            if (student != null) {
                if (phone != null) student.setPhone(phone);
                if (email != null) student.setEmail(email);
                if (address != null) student.setAddress(address);
                if (gender != null) student.setGender(gender);
                if (age != null) student.setAge(age);
                studentService.update(student);
            }
        } else if ("TEACHER".equals(user.getRole())) {
            Teacher teacher = teacherService.findByName(user.getRealName());
            if (teacher != null) {
                if (phone != null) teacher.setPhone(phone);
                if (email != null) teacher.setEmail(email);
                if (gender != null) teacher.setGender(gender);
                teacherService.update(teacher);
            }
        }
        return "redirect:/user/profile";
    }
}
