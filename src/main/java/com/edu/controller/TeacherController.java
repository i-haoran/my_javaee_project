package com.edu.controller;

import com.edu.entity.Teacher;
import com.edu.service.TeacherService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/teacher")
public class TeacherController {

    @Autowired
    private TeacherService teacherService;

    @GetMapping("/list")
    public String list(Teacher teacher, Model model) {
        model.addAttribute("list", teacherService.findAll(teacher));
        return "teacher/list";
    }

    @GetMapping("/add")
    public String add() {
        return "teacher/add";
    }

    @PostMapping("/add")
    public String add(Teacher teacher) {
        teacherService.insert(teacher);
        return "redirect:/teacher/list";
    }

    @GetMapping("/edit/{id}")
    public String edit(@PathVariable Integer id, Model model) {
        model.addAttribute("teacher", teacherService.findById(id));
        return "teacher/edit";
    }

    @PostMapping("/edit")
    public String edit(Teacher teacher) {
        teacherService.update(teacher);
        return "redirect:/teacher/list";
    }

    @GetMapping("/delete/{id}")
    public String delete(@PathVariable Integer id) {
        teacherService.deleteById(id);
        return "redirect:/teacher/list";
    }
}
