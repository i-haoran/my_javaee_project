package com.edu.dao;

import com.edu.entity.Department;
import java.util.List;

public interface DepartmentDao {
    Department findById(Integer id);
    List<Department> findAll(Department dept);
    int insert(Department dept);
    int update(Department dept);
    int deleteById(Integer id);
}
