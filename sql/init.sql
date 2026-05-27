-- ============================================================
-- 教务管理系统 数据库初始化脚本
-- Educational Administration System - Database Init
-- ============================================================

CREATE DATABASE IF NOT EXISTS edu_db DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE edu_db;

-- ============================================================
-- 1. 院系表 t_department
-- ============================================================
DROP TABLE IF EXISTS t_department;
CREATE TABLE t_department (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    dept_no     VARCHAR(20)  NOT NULL UNIQUE COMMENT '院系编号',
    name        VARCHAR(100) NOT NULL COMMENT '院系名称',
    description VARCHAR(500) DEFAULT NULL COMMENT '描述',
    status      INT          DEFAULT 1 COMMENT '状态 0-禁用 1-启用',
    INDEX idx_dept_no (dept_no)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='院系表';

-- ============================================================
-- 2. 学生表 t_student
-- ============================================================
DROP TABLE IF EXISTS t_student;
CREATE TABLE t_student (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    student_no  VARCHAR(20)  NOT NULL UNIQUE COMMENT '学号',
    name        VARCHAR(50)  NOT NULL COMMENT '姓名',
    gender      VARCHAR(4)   DEFAULT '男' COMMENT '性别',
    age         INT          DEFAULT NULL COMMENT '年龄',
    class_name  VARCHAR(50)  DEFAULT NULL COMMENT '班级',
    phone       VARCHAR(20)  DEFAULT NULL COMMENT '电话',
    email       VARCHAR(100) DEFAULT NULL COMMENT '邮箱',
    address     VARCHAR(200) DEFAULT NULL COMMENT '地址',
    dept_id     INT          DEFAULT NULL COMMENT '所属院系ID',
    status      INT          DEFAULT 1 COMMENT '状态 0-禁用 1-启用',
    INDEX idx_student_no (student_no),
    INDEX idx_dept_id (dept_id),
    CONSTRAINT fk_student_dept FOREIGN KEY (dept_id) REFERENCES t_department(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='学生表';

-- ============================================================
-- 3. 教师表 t_teacher
-- ============================================================
DROP TABLE IF EXISTS t_teacher;
CREATE TABLE t_teacher (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    teacher_no  VARCHAR(20)  NOT NULL UNIQUE COMMENT '教师编号',
    name        VARCHAR(50)  NOT NULL COMMENT '姓名',
    gender      VARCHAR(4)   DEFAULT '男' COMMENT '性别',
    title       VARCHAR(50)  DEFAULT NULL COMMENT '职称',
    phone       VARCHAR(20)  DEFAULT NULL COMMENT '电话',
    email       VARCHAR(100) DEFAULT NULL COMMENT '邮箱',
    dept_id     INT          DEFAULT NULL COMMENT '所属院系ID',
    status      INT          DEFAULT 1 COMMENT '状态 0-禁用 1-启用',
    INDEX idx_teacher_no (teacher_no),
    INDEX idx_dept_id (dept_id),
    CONSTRAINT fk_teacher_dept FOREIGN KEY (dept_id) REFERENCES t_department(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='教师表';

-- ============================================================
-- 4. 课程表 t_course
-- ============================================================
DROP TABLE IF EXISTS t_course;
CREATE TABLE t_course (
    id           INT AUTO_INCREMENT PRIMARY KEY,
    course_no    VARCHAR(20)  NOT NULL UNIQUE COMMENT '课程编号',
    name         VARCHAR(100) NOT NULL COMMENT '课程名称',
    credit       DOUBLE       DEFAULT 0 COMMENT '学分',
    hours        INT          DEFAULT 0 COMMENT '学时',
    type         VARCHAR(20)  DEFAULT '选修' COMMENT '类型 必修/选修',
    teacher_id   INT          DEFAULT NULL COMMENT '授课教师ID',
    dept_id      INT          DEFAULT NULL COMMENT '开课院系ID',
    max_students INT          DEFAULT 100 COMMENT '最大选课人数',
    description  VARCHAR(500) DEFAULT NULL COMMENT '课程描述',
    status       INT          DEFAULT 1 COMMENT '状态 0-禁用 1-启用',
    INDEX idx_course_no (course_no),
    INDEX idx_teacher_id (teacher_id),
    CONSTRAINT fk_course_teacher FOREIGN KEY (teacher_id) REFERENCES t_teacher(id),
    CONSTRAINT fk_course_dept FOREIGN KEY (dept_id) REFERENCES t_department(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='课程表';

-- ============================================================
-- 5. 选课成绩表 t_student_course
-- ============================================================
DROP TABLE IF EXISTS t_student_course;
CREATE TABLE t_student_course (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    student_id  INT          NOT NULL COMMENT '学生ID',
    course_id   INT          NOT NULL COMMENT '课程ID',
    score       DOUBLE       DEFAULT NULL COMMENT '成绩',
    semester    VARCHAR(20)  DEFAULT NULL COMMENT '学期',
    status      VARCHAR(20)  DEFAULT '已选' COMMENT '状态 已选/已修/退选',
    create_time DATETIME     DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    INDEX idx_student_id (student_id),
    INDEX idx_course_id (course_id),
    UNIQUE KEY uk_student_course (student_id, course_id),
    CONSTRAINT fk_sc_student FOREIGN KEY (student_id) REFERENCES t_student(id),
    CONSTRAINT fk_sc_course FOREIGN KEY (course_id) REFERENCES t_course(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='选课成绩表';

-- ============================================================
-- 6. 用户表 t_user
-- ============================================================
DROP TABLE IF EXISTS t_user;
CREATE TABLE t_user (
    id        INT AUTO_INCREMENT PRIMARY KEY,
    username  VARCHAR(50)  NOT NULL UNIQUE COMMENT '用户名',
    password  VARCHAR(100) NOT NULL COMMENT '密码(MD5)',
    role      VARCHAR(20)  NOT NULL COMMENT '角色 ADMIN/TEACHER/STUDENT',
    real_name VARCHAR(50)  DEFAULT NULL COMMENT '真实姓名',
    status    INT          DEFAULT 1 COMMENT '状态 0-禁用 1-启用',
    INDEX idx_username (username)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户表';

-- ============================================================
-- 插入初始数据
-- ============================================================

-- 院系
INSERT INTO t_department (dept_no, name, description) VALUES
('DEPT001', '计算机科学与技术学院', '计算机科学与技术相关专业'),
('DEPT002', '数学与统计学院', '数学与统计相关专业'),
('DEPT003', '外国语学院', '外语教学与研究'),
('DEPT004', '经济管理学院', '经济与管理类专业');

-- 学生
INSERT INTO t_student (student_no, name, gender, age, class_name, phone, email, dept_id) VALUES
('2021001', '张三', '男', 20, '计科2101班', '13800138001', 'zhangsan@edu.cn', 1),
('2021002', '李四', '女', 19, '计科2101班', '13800138002', 'lisi@edu.cn', 1),
('2021003', '王五', '男', 20, '数学2101班', '13800138003', 'wangwu@edu.cn', 2),
('2021004', '赵六', '女', 19, '英语2101班', '13800138004', 'zhaoliu@edu.cn', 3),
('2021005', '孙七', '男', 21, '经管2101班', '13800138005', 'sunqi@edu.cn', 4);

-- 教师
INSERT INTO t_teacher (teacher_no, name, gender, title, phone, email, dept_id) VALUES
('T001', '张教授', '男', '教授', '13900139001', 'zhangprof@edu.cn', 1),
('T002', '李教授', '女', '副教授', '13900139002', 'liprof@edu.cn', 1),
('T003', '王教授', '男', '教授', '13900139003', 'wangprof@edu.cn', 2),
('T004', '陈教授', '女', '讲师', '13900139004', 'chenprof@edu.cn', 3),
('T005', '刘教授', '男', '副教授', '13900139005', 'liuprof@edu.cn', 4);

-- 课程
INSERT INTO t_course (course_no, name, credit, hours, type, teacher_id, dept_id, max_students, description) VALUES
('C001', 'Java程序设计', 4, 64, '必修', 1, 1, 100, 'Java编程基础与面向对象设计'),
('C002', '数据结构', 4, 64, '必修', 2, 1, 80, '常用数据结构与算法'),
('C003', '数据库原理', 3, 48, '必修', 1, 1, 80, '数据库系统原理与应用'),
('C004', '高等数学', 5, 80, '必修', 3, 2, 120, '高等数学课程'),
('C005', '大学英语', 3, 48, '必修', 4, 3, 120, '大学英语课程'),
('C006', '经济学原理', 3, 48, '选修', 5, 4, 60, '经济学基础理论');

-- 用户 (密码默认为 123456 的MD5: e10adc3949ba59abbe56e057f20f883e)
INSERT INTO t_user (username, password, role, real_name) VALUES
('admin',   'e10adc3949ba59abbe56e057f20f883e', 'ADMIN',   '系统管理员'),
('teacher1','e10adc3949ba59abbe56e057f20f883e', 'TEACHER', '张教授'),
('teacher2','e10adc3949ba59abbe56e057f20f883e', 'TEACHER', '李教授'),
('student1','e10adc3949ba59abbe56e057f20f883e', 'STUDENT', '张三'),
('student2','e10adc3949ba59abbe56e057f20f883e', 'STUDENT', '李四'),
('student3','e10adc3949ba59abbe56e057f20f883e', 'STUDENT', '王五');

-- 选课记录
INSERT INTO t_student_course (student_id, course_id, score, semester, status) VALUES
(1, 1, 85, '2024-2025-1', '已修'),
(1, 2, 90, '2024-2025-1', '已修'),
(1, 3, NULL, '2024-2025-2', '已选'),
(2, 1, 78, '2024-2025-1', '已修'),
(2, 3, NULL, '2024-2025-2', '已选'),
(3, 4, 92, '2024-2025-1', '已修'),
(4, 5, 88, '2024-2025-1', '已修');
