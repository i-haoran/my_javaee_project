package com.edu.service.impl;

import com.edu.dao.DepartmentDao;
import com.edu.entity.Department;
import com.edu.service.DepartmentService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import java.util.List;

@Service
@Transactional
public class DepartmentServiceImpl implements DepartmentService {

    @Autowired
    private DepartmentDao departmentDao;

    @Override
    public List<Department> findAll(Department dept) {
        return departmentDao.findAll(dept);
    }

    @Override
    public Department findById(Integer id) {
        return departmentDao.findById(id);
    }

    @Override
    public int insert(Department dept) {
        return departmentDao.insert(dept);
    }

    @Override
    public int update(Department dept) {
        return departmentDao.update(dept);
    }

    @Override
    public int deleteById(Integer id) {
        return departmentDao.deleteById(id);
    }
}
