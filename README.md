# 教务管理系统

基于 SSM（Spring + Spring MVC + MyBatis）的 Java EE 教务管理系统。

## 环境要求

- JDK 8+（项目使用 JDK 26）
- Maven 3+
- MySQL 8.0

## 快速启动

### 方式一：一键启动

```bash
cd /d E:\javaee课设\edu-admin-system
run.bat
```

自动检测 JDK/Maven/MySQL 路径，启动 MySQL（端口 3307）、建库建表、启动 Jetty。

### 方式二：手动启动

```bash
# 1. 启动 MySQL
start "" /B "D:\MySQL\MySQL Server 8.0\bin\mysqld" --no-defaults --port=3307 --datadir="D:\MySQL\MySQL Server 8.0\Data"

# 2. 初始化数据库
"D:\MySQL\MySQL Server 8.0\bin\mysql" -u root -proot -P 3307 < sql\init.sql

# 3. 启动 Jetty
"D:\apache-maven-3.9.16-bin\apache-maven-3.9.16\bin\mvn.cmd" jetty:run -DskipTests
```

### 访问地址

http://localhost:8080/edu-admin/

## 默认账号

| 角色 | 用户名 | 密码 |
|------|--------|------|
| 管理员 | admin | 123456 |
| 教师 | teacher1 | 123456 |
| 教师 | teacher2 | 123456 |
| 学生 | student1 | 123456 |
| 学生 | student2 | 123456 |

## 权限说明

- **管理员**：全部功能（学生/教师/课程/院系/用户管理）
- **教师**：课程查看（仅自己教的）+ 成绩录入（仅任教课程）
- **学生**：选课中心 + 我的课程 + 成绩查询 + 退选/重选
- **通用**：个人信息查看/修改 + 修改密码

## 技术栈

| 层面 | 技术 | 版本 |
|------|------|------|
| 框架 | Spring + Spring MVC | 5.3.20 |
| ORM | MyBatis + mybatis-spring | 3.5.10 / 2.0.7 |
| 数据库 | MySQL 8.0 + Druid | 1.2.11 |
| 服务器 | Jetty (Maven 插件) | 9.4.51 |
| 前端 | JSP + JSTL + EL | — |
| 构建 | Maven | 3.9 |

## 项目结构

```
edu-admin-system/
├── README.md                           # 本文件
├── run.bat                             # 一键启动脚本
├── pom.xml                             # Maven 依赖
├── sql/init.sql                        # 数据库初始化
├── 项目介绍.md                          # 项目详细介绍
├── 演讲稿.md                            # 答辩演讲稿 + Q&A
├── JavaEE技术课程设计报告.docx            # 课程设计报告 Word版
├── gen_report.py                       # 报告生成脚本
├── src/main/java/com/edu/
│   ├── controller/                     # 7个控制器
│   ├── service/                        # 业务接口
│   ├── service/impl/                   # 业务实现
│   ├── dao/                            # 数据访问接口
│   ├── entity/                         # 6个实体类
│   └── interceptor/                    # 登录拦截器
├── src/main/resources/
│   ├── jdbc.properties                 # 数据库连接
│   ├── mybatis-config.xml
│   ├── spring/                         # Spring 配置
│   └── mapper/                         # MyBatis SQL 映射
└── src/main/webapp/
    ├── static/css/style.css
    └── WEB-INF/jsp/                    # JSP 页面
```

## 注意事项

1. MySQL 运行在 **3307 端口**（不占用系统已安装的 MySQL80 服务）
2. Jetty 运行在 **8080 端口**
3. MySQL 密码：**root / root**
4. 重启电脑后需重新启动 MySQL
5. JSP 文件编码为 UTF-8（无 BOM）

## 常见问题

**8080 端口被占用：**
```
netstat -ano | findstr :8080
taskkill /PID 进程号 /F
```

**编译失败：**
确认 JAVA_HOME 指向 `D:\java环境`

**数据库连不上：**
检查 `jdbc.properties` 中端口是否为 `3307`，密码是否为 `root`
