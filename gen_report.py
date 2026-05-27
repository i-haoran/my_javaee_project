# -*- coding: utf-8 -*-
from docx import Document
from docx.shared import Pt, Cm
from docx.enum.text import WD_ALIGN_PARAGRAPH
from docx.enum.table import WD_TABLE_ALIGNMENT
from docx.oxml.ns import qn
import os

doc = Document()

style = doc.styles['Normal']
font = style.font
font.name = '宋体'
font.size = Pt(12)
style.element.rPr.rFonts.set(qn('w:eastAsia'), '宋体')

for _ in range(3):
    doc.add_paragraph('')

title = doc.add_paragraph()
title.alignment = WD_ALIGN_PARAGRAPH.CENTER
run = title.add_run('《Java EE技术课程设计》')
run.font.size = Pt(22)
run.bold = True
run.font.name = '黑体'
run.element.rPr.rFonts.set(qn('w:eastAsia'), '黑体')

title2 = doc.add_paragraph()
title2.alignment = WD_ALIGN_PARAGRAPH.CENTER
run2 = title2.add_run('设计报告')
run2.font.size = Pt(22)
run2.bold = True
run2.font.name = '黑体'
run2.element.rPr.rFonts.set(qn('w:eastAsia'), '黑体')

doc.add_paragraph('')

info_table = doc.add_table(rows=6, cols=4)
info_table.alignment = WD_TABLE_ALIGNMENT.CENTER
info_data = [
    ['班级', '', '学号', ''],
    ['姓名', '', '学期', '2026春'],
    ['SSM框架整合评分\n（满分10）', '', '视图层评分\n（满分10）', ''],
    ['拓展框架与插件评分\n（满分5）', '', '设计说明评分\n（满分25）', ''],
    ['报告总得分\n（总评满分50）', '', '', ''],
    ['', '', '', ''],
]
for i, row_data in enumerate(info_data):
    for j, cell_text in enumerate(row_data):
        cell = info_table.cell(i, j)
        cell.text = cell_text
        for paragraph in cell.paragraphs:
            paragraph.alignment = WD_ALIGN_PARAGRAPH.CENTER
            for r in paragraph.runs:
                r.font.size = Pt(10.5)

doc.add_paragraph('')
doc.add_paragraph('')

school = doc.add_paragraph()
school.alignment = WD_ALIGN_PARAGRAPH.CENTER
run = school.add_run('盐城工学院 信息工程学院')
run.font.size = Pt(16)
run.bold = True
run.font.name = '黑体'
run.element.rPr.rFonts.set(qn('w:eastAsia'), '黑体')

doc.add_paragraph('')

hint = doc.add_paragraph()
hint.alignment = WD_ALIGN_PARAGRAPH.LEFT
run = hint.add_run('提示：报告可由以下部分组成，但并非固定要求，你可以根据自己的意愿组织撰写不同的内容部分。')
run.font.size = Pt(10)
run.italic = True

doc.add_page_break()

def add_h(text, level=1):
    h = doc.add_heading(text, level=level)
    for r in h.runs:
        r.font.name = '黑体'
        r.element.rPr.rFonts.set(qn('w:eastAsia'), '黑体')
    return h

def add_p(text, bold=False):
    p = doc.add_paragraph()
    p.paragraph_format.first_line_indent = Cm(0.75)
    run = p.add_run(text)
    run.font.name = '宋体'
    run.font.size = Pt(12)
    run.element.rPr.rFonts.set(qn('w:eastAsia'), '宋体')
    run.bold = bold
    return p

def add_code(text):
    p = doc.add_paragraph()
    p.paragraph_format.space_before = Pt(0)
    p.paragraph_format.space_after = Pt(0)
    run = p.add_run(text)
    run.font.name = 'Courier New'
    run.font.size = Pt(9)
    return p

# ===== 一、课题需求 =====
add_h('一、课题需求', level=1)

add_h('1.1 课题目标', level=2)
add_p('开发一个基于 SSM 框架（Spring + Spring MVC + MyBatis）的教务管理系统，实现高校教务管理的核心业务流程，包括学生信息管理、教师信息管理、课程管理、院系管理、学生选课、成绩录入、用户权限控制等功能。系统要求支持三种角色（管理员、教师、学生）的分级权限管理，不同角色拥有不同的功能访问权限。')

add_h('1.2 功能需求', level=2)
add_p('系统共包含以下核心功能模块：')

ft = doc.add_table(rows=13, cols=3, style='Light Grid Accent 1')
ft.alignment = WD_TABLE_ALIGNMENT.CENTER
for i, h in enumerate(['功能模块', '功能描述', '面向角色']):
    ft.cell(0, i).text = h
    for p in ft.cell(0, i).paragraphs:
        for r in p.runs:
            r.bold = True
funcs = [
    ['登录认证', '用户名/密码登录，MD5加密验证', '所有用户'],
    ['学生管理', '学生信息的增删改查', '管理员'],
    ['教师管理', '教师信息的增删改查', '管理员'],
    ['课程管理', '课程信息的增删改查', '管理员/教师（只读）'],
    ['院系管理', '院系信息的增删改查', '管理员'],
    ['用户管理', '登录账号的增删改查', '管理员'],
    ['选课中心', '学生查看可选课程、选课、退选', '学生'],
    ['我的课程', '查看已选课程列表', '学生'],
    ['成绩查询', '查看已修课程成绩', '学生'],
    ['成绩录入', '为任教课程的学生录入成绩', '教师'],
    ['个人信息', '查看和修改个人资料', '所有用户'],
    ['修改密码', '修改登录密码（需验证旧密码）', '所有用户'],
]
for i, row_data in enumerate(funcs):
    for j, cell_text in enumerate(row_data):
        ft.cell(i+1, j).text = cell_text

add_h('1.3 用户需求', level=2)
add_p('管理员：需要完整的数据管理能力，对所有基础数据进行增删改查操作，维护系统正常运行。')
add_p('教师：需要查看自己授课的课程信息，管理选课学生的成绩，但不能修改课程信息和其他教师的数据。')
add_p('学生：需要浏览可选课程并进行选课/退选操作，查看自己的课程表和已修课程成绩。')

add_h('1.4 非功能需求', level=2)
add_p('（1）密码以 MD5 加密形式存储，不存明文。')
add_p('（2）未登录用户无法访问任何功能页面。')
add_p('（3）不同角色只能看到自己权限范围内的功能和数据。')
add_p('（4）选课需进行去重检测和人数上限检查。')

# ===== 二、课题总体设计 =====
add_h('二、课题总体设计', level=1)

add_h('2.1 软件组织结构', level=2)
add_p('项目采用标准的 Maven 项目结构，源代码按三层架构组织：')
add_code('edu-admin-system/')
add_code('├── pom.xml                          # Maven 依赖管理')
add_code('├── run.bat                          # 一键启动脚本')
add_code('├── sql/init.sql                     # 数据库初始化脚本')
add_code('├── src/main/java/com/edu/           # Java 源码')
add_code('│   ├── controller/                  # 控制器层（7个）')
add_code('│   ├── service/                     # 业务接口（6个）')
add_code('│   ├── service/impl/                # 业务实现（6个）')
add_code('│   ├── dao/                         # 数据访问接口（6个）')
add_code('│   ├── entity/                      # 实体类（6个）')
add_code('│   └── interceptor/                 # 拦截器（1个）')
add_code('├── src/main/resources/              # 配置文件')
add_code('│   ├── jdbc.properties              # 数据库连接')
add_code('│   ├── mybatis-config.xml           # MyBatis 配置')
add_code('│   ├── spring/                      # Spring 配置')
add_code('│   └── mapper/                      # SQL 映射文件')
add_code('└── src/main/webapp/                 # 前端页面')
add_code('    └── WEB-INF/jsp/                 # JSP 视图文件')

add_h('2.2 系统架构图', level=2)
add_p('系统采用经典的 SSM 三层架构：')
add_code('┌──────────────────────────────────────────────┐')
add_code('│        表示层：JSP + JSTL + EL + CSS         │')
add_code('├──────────────────────┬───────────────────────┤')
add_code('│  控制层：Spring MVC（7个Controller）         │')
add_code('│  LoginInterceptor 拦截未登录请求              │')
add_code('├──────────────────────┬───────────────────────┤')
add_code('│  业务层：Spring Service + @Transactional     │')
add_code('├──────────────────────┬───────────────────────┤')
add_code('│  持久层：MyBatis DAO + XML SQL映射           │')
add_code('├──────────────────────┬───────────────────────┤')
add_code('│  数据层：MySQL 8.0 + Druid连接池             │')
add_code('└──────────────────────────────────────────────┘')

add_h('2.3 总体请求流程', level=2)
add_p('用户发起请求的完整处理流程如下：')
add_code('用户 → 浏览器 → HTTP请求')
add_code('              │')
add_code('              ▼')
add_code('        LoginInterceptor（检查session）')
add_code('              │')
add_code('         ┌────┴────┐')
add_code('         │ 已登录？ │')
add_code('         └────┬────┘')
add_code('         ┌────┴────┐')
add_code('         │  是/否   │')
add_code('         └────┬────┘')
add_code('    ┌────────┴────────┐')
add_code('    ▼                  ▼')
add_code(' Controller处理    重定向到/login')
add_code('    │')
add_code('    ▼')
add_code(' Service → DAO → MyBatis → MySQL')
add_code('    │')
add_code('    ▼')
add_code(' 返回 JSP 视图 → 浏览器渲染')

# ===== 三、课题详细设计 =====
add_h('三、课题详细设计', level=1)

add_h('3.1 数据库设计', level=2)

add_h('3.1.1 实体关系设计', level=3)
add_p('系统共设计 6 张表。t_department（院系）与 t_student（学生）为一对多关系、t_department 与 t_teacher（教师）为一对多关系、t_teacher 与 t_course（课程）为一对多关系。t_student 与 t_course 为多对多关系，通过关联表 t_student_course 实现。')

add_h('3.1.2 表结构设计', level=3)

tables = [
    ('t_user（用户登录表）', [
        ('id', 'INT (PK)', '主键自增'),
        ('username', 'VARCHAR(50)', '用户名，唯一'),
        ('password', 'VARCHAR(100)', 'MD5加密密码'),
        ('role', 'VARCHAR(20)', '角色：ADMIN/TEACHER/STUDENT'),
        ('real_name', 'VARCHAR(50)', '真实姓名'),
        ('status', 'INT', '状态：1-启用 0-禁用'),
    ]),
    ('t_department（院系表）', [
        ('id', 'INT (PK)', '主键自增'),
        ('dept_no', 'VARCHAR(50)', '院系编号'),
        ('name', 'VARCHAR(100)', '院系名称'),
        ('description', 'VARCHAR(255)', '描述'),
        ('status', 'INT', '状态'),
    ]),
    ('t_student（学生信息表）', [
        ('id', 'INT (PK)', '主键自增'),
        ('student_no', 'VARCHAR(50)', '学号'),
        ('name', 'VARCHAR(100)', '姓名'),
        ('gender', 'VARCHAR(10)', '性别'),
        ('age', 'INT', '年龄'),
        ('class_name', 'VARCHAR(100)', '班级'),
        ('phone', 'VARCHAR(20)', '电话'),
        ('email', 'VARCHAR(100)', '邮箱'),
        ('address', 'VARCHAR(255)', '地址'),
        ('dept_id', 'INT (FK)', '院系ID→t_department.id'),
        ('status', 'INT', '状态'),
    ]),
    ('t_teacher（教师信息表）', [
        ('id', 'INT (PK)', '主键自增'),
        ('teacher_no', 'VARCHAR(50)', '教师编号'),
        ('name', 'VARCHAR(100)', '姓名'),
        ('gender', 'VARCHAR(10)', '性别'),
        ('title', 'VARCHAR(50)', '职称'),
        ('phone', 'VARCHAR(20)', '电话'),
        ('email', 'VARCHAR(100)', '邮箱'),
        ('dept_id', 'INT (FK)', '院系ID→t_department.id'),
        ('status', 'INT', '状态'),
    ]),
    ('t_course（课程表）', [
        ('id', 'INT (PK)', '主键自增'),
        ('course_no', 'VARCHAR(50)', '课程编号'),
        ('name', 'VARCHAR(100)', '课程名称'),
        ('credit', 'DOUBLE', '学分'),
        ('hours', 'INT', '学时'),
        ('type', 'VARCHAR(20)', '类型：必修/选修'),
        ('teacher_id', 'INT (FK)', '授课教师ID→t_teacher.id'),
        ('dept_id', 'INT (FK)', '开课院系ID→t_department.id'),
        ('max_students', 'INT', '最大选课人数'),
        ('description', 'VARCHAR(255)', '课程描述'),
        ('status', 'INT', '状态'),
    ]),
    ('t_student_course（选课成绩关联表）', [
        ('id', 'INT (PK)', '主键自增'),
        ('student_id', 'INT (FK)', '学生ID→t_student.id'),
        ('course_id', 'INT (FK)', '课程ID→t_course.id'),
        ('score', 'DOUBLE', '成绩（教师录入）'),
        ('semester', 'VARCHAR(50)', '学期'),
        ('status', 'VARCHAR(20)', '状态：已选/已修/退选'),
        ('create_time', 'DATETIME', '创建时间'),
    ]),
]

for name, fields in tables:
    add_p(name, bold=True)
    tbl = doc.add_table(rows=len(fields)+1, cols=3, style='Light Grid Accent 1')
    for j, h in enumerate(['字段名', '类型', '说明']):
        tbl.cell(0, j).text = h
        for p in tbl.cell(0, j).paragraphs:
            for r in p.runs:
                r.bold = True
    for i, (fn, ft, fd) in enumerate(fields):
        tbl.cell(i+1, 0).text = fn
        tbl.cell(i+1, 1).text = ft
        tbl.cell(i+1, 2).text = fd

add_h('3.2 核心业务流程', level=2)

add_h('3.2.1 登录流程', level=3)
add_code('用户提交表单 → LoginController.doLogin()')
add_code('  → UserService.login(username, password)')
add_code('    → UserDao.findByUsername(username) 查库')
add_code('    → MD5(password) == user.password ?')
add_code('    → user.status == 1 ?')
add_code('  → 成功：user存session → redirect:/index')
add_code('  → 失败：返回login.jsp + 错误提示')

add_h('3.2.2 选课流程', level=3)
add_code('学生点击选课 → CourseController.selectCourse()')
add_code('  → StudentCourseService.selectCourse()')
add_code('    1. findByStudentAndCourse() → 已选？返回-1；退选？恢复为已选')
add_code('    2. countByCourseId() ≥ maxStudents？返回-2')
add_code('    3. 插入t_student_course（status="已选"）')
add_code('  → redirect:/course/select/list + 提示消息')

add_h('3.3 权限控制设计', level=2)
add_p('系统采用三层权限校验机制：')
add_p('第一层——拦截器（LoginInterceptor）：拦截除 /login、/static/ 外的所有请求，检查 session 中是否有 user 对象，无则重定向到登录页。')
add_p('第二层——Controller 角色校验：在 Controller 方法中根据 user.getRole() 判断操作权限。如教师查看课程时只返回自己的课程，非管理员不能执行增删改操作。')
add_p('第三层——JSP 视图控制：页面使用 <c:if> 标签根据 sessionScope.user.role 显示不同菜单按钮，不同角色看到不同的功能入口。')

# ===== 四、项目工程实现说明 =====
add_h('四、项目工程实现说明', level=1)

add_h('4.1 项目多层架构说明', level=2)
add_p('系统采用标准的 SSM 三层架构（Controller → Service → DAO），每层职责清晰。Controller 层共 7 个控制器，负责接收 HTTP 请求、参数校验、调用 Service、返回视图或重定向。Service 层负责业务逻辑处理，标注 @Service 和 @Transactional 注解，由 Spring 管理事务。DAO 层基于 MyBatis 框架，定义接口方法，XML 文件编写 SQL 语句，支持动态 SQL 查询。')

add_h('4.2 核心配置代码', level=2)

add_h('4.2.1 web.xml — Spring MVC入口', level=3)
add_code('<!-- Spring编码过滤器：解决中文乱码 -->')
add_code('<filter>')
add_code('  <filter-name>encodingFilter</filter-name>')
add_code('  <filter-class>org.springframework.web.filter.CharacterEncodingFilter</filter-class>')
add_code('  <init-param><param-name>encoding</param-name><param-value>UTF-8</param-value></init-param>')
add_code('</filter>')
add_code('')
add_code('<!-- Spring MVC前端控制器 -->')
add_code('<servlet>')
add_code('  <servlet-name>dispatcher</servlet-name>')
add_code('  <servlet-class>org.springframework.web.servlet.DispatcherServlet</servlet-class>')
add_code('  <init-param>')
add_code('    <param-name>contextConfigLocation</param-name>')
add_code('    <param-value>classpath:spring/springmvc.xml</param-value>')
add_code('  </init-param>')
add_code('  <load-on-startup>1</load-on-startup>')
add_code('</servlet>')

add_h('4.2.2 applicationContext.xml — Spring+MyBatis整合', level=3)
add_code('<!-- Druid数据源 -->')
add_code('<bean id="dataSource" class="com.alibaba.druid.pool.DruidDataSource">')
add_code('  <property name="url" value="${jdbc.url}"/>')
add_code('  <property name="username" value="${jdbc.username}"/>')
add_code('  <property name="password" value="${jdbc.password}"/>')
add_code('</bean>')
add_code('')
add_code('<!-- MyBatis会话工厂 -->')
add_code('<bean id="sqlSessionFactory"') 
add_code('  class="org.mybatis.spring.SqlSessionFactoryBean">')
add_code('  <property name="dataSource" ref="dataSource"/>')
add_code('  <property name="mapperLocations" value="classpath:mapper/*.xml"/>')
add_code('</bean>')
add_code('')
add_code('<!-- 事务管理 -->')
add_code('<bean id="transactionManager"')
add_code('  class="org.springframework.jdbc.datasource.DataSourceTransactionManager"/>')
add_code('<tx:annotation-driven/>')

add_h('4.2.3 springmvc.xml — MVC配置', level=3)
add_code('<!-- Controller扫描 -->')
add_code('<context:component-scan base-package="com.edu.controller"/>')
add_code('')
add_code('<!-- JSP视图解析器 -->')
add_code('<bean class="org.springframework.web.servlet.view')
add_code('  .InternalResourceViewResolver">')
add_code('  <property name="prefix" value="/WEB-INF/jsp/"/>')
add_code('  <property name="suffix" value=".jsp"/>')
add_code('</bean>')
add_code('')
add_code('<!-- 拦截器 -->')
add_code('<mvc:interceptors>')
add_code('  <mvc:interceptor>')
add_code('    <mvc:mapping path="/**"/>')
add_code('    <mvc:exclude-mapping path="/static/**"/>')
add_code('    <mvc:exclude-mapping path="/login"/>')
add_code('    <mvc:exclude-mapping path="/user/login"/>')
add_code('    <bean class="com.edu.interceptor.LoginInterceptor"/>')
add_code('  </mvc:interceptor>')
add_code('</mvc:interceptors>')

add_h('4.3 核心业务代码', level=2)

add_h('4.3.1 登录验证（UserServiceImpl.java）', level=3)
add_code('@Override')
add_code('public User login(String username, String password) {')
add_code('    User user = userDao.findByUsername(username);')
add_code('    String md5Pwd = DigestUtils.md5DigestAsHex(password.getBytes());')
add_code('    if (user != null && user.getPassword().equals(md5Pwd)')
add_code('            && user.getStatus() == 1) {')
add_code('        return user;')
add_code('    }')
add_code('    return null;')
add_code('}')

add_h('4.3.2 选课逻辑（StudentCourseServiceImpl.java）', level=3)
add_code('@Override @Transactional')
add_code('public int selectCourse(Integer studentId, Integer courseId, String semester) {')
add_code('    // 1. 检查是否已选或曾退选')
add_code('    StudentCourse existing = studentCourseDao')
add_code('            .findByStudentAndCourse(studentId, courseId);')
add_code('    if (existing != null) {')
add_code('        if ("退选".equals(existing.getStatus())) {')
add_code('            existing.setStatus("已选"); // 恢复选课')
add_code('            studentCourseDao.update(existing);')
add_code('            return 1;')
add_code('        }')
add_code('        return -1; // 已选')
add_code('    }')
add_code('    // 2. 检查是否满员')
add_code('    int count = studentCourseDao.countByCourseId(courseId);')
add_code('    Course course = courseDao.findById(courseId);')
add_code('    if (course != null && course.getMaxStudents() != null')
add_code('            && count >= course.getMaxStudents()) {')
add_code('        return -2; // 满员')
add_code('    }')
add_code('    // 3. 执行选课')
add_code('    StudentCourse sc = new StudentCourse();')
add_code('    sc.setStudentId(studentId);')
add_code('    sc.setCourseId(courseId);')
add_code('    sc.setStatus("已选");')
add_code('    return studentCourseDao.insert(sc);')
add_code('}')

add_h('4.3.3 多表关联查询SQL', level=3)
add_code('<select id="findByStudentId" resultMap="scMap">')
add_code('    SELECT sc.*, s.student_no, s.name AS student_name,')
add_code('           c.course_no, c.name AS course_name,')
add_code('           c.credit, t.name AS teacher_name')
add_code('    FROM t_student_course sc')
add_code('    LEFT JOIN t_student s ON sc.student_id = s.id')
add_code('    LEFT JOIN t_course c ON sc.course_id = c.id')
add_code('    LEFT JOIN t_teacher t ON c.teacher_id = t.id')
add_code('    WHERE sc.student_id = #{studentId}')
add_code('</select>')

add_h('4.4 Jetty Maven插件配置', level=2)
add_p('项目使用 Jetty 9.4 Maven 插件替代传统的 Tomcat 7 插件，以兼容 JDK 26。')
add_code('<!-- Jetty Maven插件 -->')
add_code('<plugin>')
add_code('  <groupId>org.eclipse.jetty</groupId>')
add_code('  <artifactId>jetty-maven-plugin</artifactId>')
add_code('  <version>9.4.51.v20230217</version>')
add_code('  <configuration>')
add_code('    <webApp><contextPath>/edu-admin</contextPath></webApp>')
add_code('    <httpConnector><port>8080</port></httpConnector>')
add_code('  </configuration>')
add_code('</plugin>')

# ===== 五、项目运行说明 =====
add_h('五、项目运行说明', level=1)

add_h('5.1 环境要求', level=2)
add_p('JDK 8+（项目使用 JDK 26 开发）、Maven 3+、MySQL 8.0。')

add_h('5.2 启动方式', level=2)
add_p('方式一：一键启动（推荐）', bold=True)
add_code('cd /d E:\\javaee课设\\edu-admin-system')
add_code('run.bat')
add_p('脚本自动检测 JDK、Maven、MySQL 路径，启动 MySQL（端口3307），初始化数据库，启动 Jetty 服务器。')
add_p('方式二：手动启动', bold=True)
add_code('1. 启动MySQL: start "" /B "D:\\MySQL\\MySQL Server 8.0\\bin\\mysqld"')
add_code('                --no-defaults --port=3307 --datadir="D:\\MySQL\\MySQL Server 8.0\\Data"')
add_code('2. 初始化数据库: mysql -u root -proot -P 3307 < sql\\init.sql')
add_code('3. 启动Jetty: mvn jetty:run -DskipTests')

add_h('5.3 默认账号', level=2)
acct = doc.add_table(rows=7, cols=3, style='Light Grid Accent 1')
acct_data = [['角色', '用户名', '密码'], ['管理员', 'admin', '123456'],
             ['教师', 'teacher1', '123456'], ['教师', 'teacher2', '123456'],
             ['学生', 'student1', '123456'], ['学生', 'student2', '123456'],
             ['学生', 'student3', '123456']]
for i, row in enumerate(acct_data):
    for j, cell in enumerate(row):
        acct.cell(i, j).text = cell

doc.add_paragraph('')
add_p('访问地址：http://localhost:8080/edu-admin/', bold=True)

# ===== 六、总结 =====
add_h('六、项目总结与展望', level=1)

add_h('6.1 项目总结', level=2)
add_p('本项目通过 SSM 框架整合，完成了一个功能完整的教务管理系统。实现的主要功能包括：')
add_p('（1）权限管理：三层权限校验（拦截器 + Controller + JSP），管理员、教师、学生各司其职。')
add_p('（2）数据管理：学生、教师、课程、院系的完整 CRUD 操作。')
add_p('（3）选课系统：支持选课、退选、重选，具备去重和满员检查。')
add_p('（4）成绩管理：教师录入成绩，学生查询成绩。')
add_p('（5）个人信息：所有角色可维护个人资料。')

add_h('6.2 技术亮点', level=2)
add_p('（1）JDK 26 兼容：使用 Jetty 9.4 Maven 插件替代传统的 Tomcat 7，完美解决 JDK 高版本兼容问题。')
add_p('（2）一键启动脚本：run.bat 自动检测开发环境路径，自动启动 MySQL 和服务器。')
add_p('（3）退选重选机制：退选不删除记录，课程可重新出现再选回，保留完整的选课历史。')
add_p('（4）MySQL 双实例：系统 MySQL80 服务与项目独立实例共存，互不干扰。')

add_h('6.3 不足与展望', level=2)
add_p('（1）前端使用 JSP 技术较为传统，可考虑升级为 Vue.js + RESTful API 前后端分离架构。')
add_p('（2）缺乏消息通知功能（如选课成功通知、成绩发布通知）。')
add_p('（3）可引入 Redis 缓存提升热门课程查询性能。')
add_p('（4）可增加课程评价、教学反馈等互动功能。')

output_path = r'E:\javaee课设\JavaEE技术课程设计报告.docx'
doc.save(output_path)
print(f'Report saved to: {output_path}')
