package com.edu.controller;

import com.edu.entity.Department;
import com.edu.service.DepartmentService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/dept")
public class DepartmentController {

    @Autowired
    private DepartmentService deptService;

    @GetMapping("/list")
    public String list(Department dept, Model model) {
        model.addAttribute("list", deptService.findAll(dept));
        return "dept/list";
    }

    @GetMapping("/add")
    public String add() {
        return "dept/add";
    }

    @PostMapping("/add")
    public String add(Department dept) {
        deptService.insert(dept);
        return "redirect:/dept/list";
    }

    @GetMapping("/edit/{id}")
    public String edit(@PathVariable Integer id, Model model) {
        model.addAttribute("dept", deptService.findById(id));
        return "dept/edit";
    }

    @PostMapping("/edit")
    public String edit(Department dept) {
        deptService.update(dept);
        return "redirect:/dept/list";
    }

    @GetMapping("/delete/{id}")
    public String delete(@PathVariable Integer id) {
        deptService.deleteById(id);
        return "redirect:/dept/list";
    }
}
