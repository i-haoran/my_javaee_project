教务管理系统 - 部署运行指南
=================================

一、环境要求
---------------------------------
1. JDK 1.8+（项目使用 JDK 26，位于 D:\java环境）
2. Apache Maven 3.6+（位于 D:\apache-maven-3.9.16）
3. MySQL 8.0+（位于 D:\MySQL\MySQL Server 8.0）
4. 浏览器（推荐 Chrome/Edge）


二、启动步骤（两条命令）
---------------------------------
打开 cmd（不要用 PowerShell），在项目目录下执行：

第1步：启动 MySQL
   start "" /B "D:\MySQL\MySQL Server 8.0\bin\mysqld" --no-defaults --port=3307 --datadir="D:\MySQL\MySQL Server 8.0\Data"

第2步：启动 Jetty
   mvn jetty:run

第3步：浏览器访问
   http://localhost:8080/edu-admin/


三、默认账号
---------------------------------
角色        用户名      密码
------     --------    --------
管理员     admin       123456
教师       teacher1    123456
学生       student1    123456


四、权限说明
---------------------------------
- 管理员（ADMIN）：全部功能
- 教师（TEACHER）：课程管理（只看自己的课，不可增删改）
                    选课管理（只看自己课程的选课记录，可录入成绩）
- 学生（STUDENT）：选课管理（选课/退选/查成绩）


五、注意事项
---------------------------------
1. MySQL 跑在 3307 端口（不占用系统已安装的 MySQL80 服务）
2. Jetty 跑在 8080 端口（如果被占用，先 taskkill /PID 号码 /F）
3. 每次重启电脑后，需要重新执行第1步启动 MySQL
4. MySQL 密码：root / root
5. 数据库 edu_db 和测试数据已初始化


六、技术栈
---------------------------------
Spring 5.3 + Spring MVC 5.3 + MyBatis 3.5
MySQL 8.0 + Druid 连接池 + Jetty 9.4
JSP + JSTL + EL
Maven


七、项目结构
---------------------------------
edu-admin-system/
├── README.txt                - 本文件
├── run.bat                   - 一键启动脚本（双击）
├── pom.xml                   - Maven 项目配置
├── sql/init.sql              - 数据库初始化脚本
└── src/
    ├── main/java/com/edu/
    │   ├── controller/       - 控制器层
    │   ├── service/          - 业务逻辑层
    │   ├── dao/              - 数据访问层
    │   ├── entity/           - 实体类
    │   └── interceptor/      - 登录拦截器
    ├── main/resources/
    │   ├── mapper/           - MyBatis 映射
    │   ├── spring/           - Spring 配置
    │   └── jdbc.properties   - 数据库连接
    └── main/webapp/          - JSP 页面 + 静态资源



八、如果遇到问题
---------------------------------
1. 8080 端口被占用：
   netstat -ano | findstr :8080
   taskkill /PID 这里填数字 /F

2. MySQL 密码错误：
   检查 jdbc.properties 中端口是否为 3307
   检查密码是否为 root

3. 编译失败：
   确认 JAVA_HOME 指向 D:\java环境
   确认 Maven 路径正确
