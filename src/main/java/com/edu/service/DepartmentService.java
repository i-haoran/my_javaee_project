package com.edu.service;

import com.edu.entity.Department;
import java.util.List;

public interface DepartmentService {
    List<Department> findAll(Department dept);
    Department findById(Integer id);
    int insert(Department dept);
    int update(Department dept);
    int deleteById(Integer id);
}
