package com.edu.controller;

import com.edu.entity.Student;
import com.edu.service.StudentService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/student")
public class StudentController {

    @Autowired
    private StudentService studentService;

    @GetMapping("/list")
    public String list(Student student, Model model) {
        model.addAttribute("list", studentService.findAll(student));
        return "student/list";
    }

    @GetMapping("/add")
    public String add() {
        return "student/add";
    }

    @PostMapping("/add")
    public String add(Student student) {
        studentService.insert(student);
        return "redirect:/student/list";
    }

    @GetMapping("/edit/{id}")
    public String edit(@PathVariable Integer id, Model model) {
        model.addAttribute("student", studentService.findById(id));
        return "student/edit";
    }

    @PostMapping("/edit")
    public String edit(Student student) {
        studentService.update(student);
        return "redirect:/student/list";
    }

    @GetMapping("/delete/{id}")
    public String delete(@PathVariable Integer id) {
        studentService.deleteById(id);
        return "redirect:/student/list";
    }
}
