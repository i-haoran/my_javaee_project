<%@ page pageEncoding="UTF-8" %>
<%@ include file="../common/header.jsp" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>学生管理</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css">
</head>
<body>
<div class="layout">
    <div class="sidebar">
        <div class="sidebar-logo">
            <h3>教务管理系统</h3>
            <p>Educational Administration</p>
        </div>
        <ul class="sidebar-menu">
            <li><a href="${pageContext.request.contextPath}/index"><span class="icon">&#9751;</span><span>首页</span></a></li>
            <li><a href="${pageContext.request.contextPath}/student/list" class="active"><span class="icon">&#9997;</span><span>学生管理</span></a></li>
            <li><a href="${pageContext.request.contextPath}/teacher/list"><span class="icon">&#9997;</span><span>教师管理</span></a></li>
            <li><a href="${pageContext.request.contextPath}/course/list"><span class="icon">&#9997;</span><span>课程管理</span></a></li>
            <li><a href="${pageContext.request.contextPath}/sc/list"><span class="icon">&#9997;</span><span>选课管理</span></a></li>
            <li><a href="${pageContext.request.contextPath}/dept/list"><span class="icon">&#9997;</span><span>院系管理</span></a></li>
            <li><a href="${pageContext.request.contextPath}/user/list"><span class="icon">&#9997;</span><span>用户管理</span></a></li>
            <li><a href="${pageContext.request.contextPath}/user/profile"><span class="icon">&#9881;</span><span>个人信息</span></a></li>
            <li><a href="${pageContext.request.contextPath}/user/password"><span class="icon">&#9881;</span><span>修改密码</span></a></li>
            <li><a href="${pageContext.request.contextPath}/logout"><span class="icon">&#10006;</span><span>退出登录</span></a></li>
        </ul>
    </div>
    <div class="main-wrapper">
        <div class="topbar">
            <div class="topbar-title">教务管理系统</div>
            <div class="topbar-right">
                <span>欢迎您，${sessionScope.user.realName}</span>
                <span>[${sessionScope.user.role == 'ADMIN' ? '管理员' : sessionScope.user.role == 'TEACHER' ? '教师' : '学生'}]</span>
                <a href="${pageContext.request.contextPath}/user/password">修改密码</a>
                <a href="${pageContext.request.contextPath}/logout">退出登录</a>
            </div>
        </div>
        <div class="content">
            <div class="page-header">
                <h2>学生管理</h2>
                <div class="actions">
                    <a href="${pageContext.request.contextPath}/student/add" class="btn btn-primary">添加学生</a>
                </div>
            </div>
            <c:if test="${not empty param.message}">
                <div class="alert alert-success">${param.message}</div>
            </c:if>
            <c:if test="${not empty message}">
                <div class="alert alert-success">${message}</div>
            </c:if>
            <form class="search-bar" action="${pageContext.request.contextPath}/student/list" method="get">
                <label for="studentNo">学号：</label>
                <input type="text" id="studentNo" name="studentNo" class="form-control" placeholder="学号" value="${param.studentNo}">
                <label for="name">姓名：</label>
                <input type="text" id="name" name="name" class="form-control" placeholder="姓名" value="${param.name}">
                <button type="submit" class="btn btn-primary btn-sm">搜索</button>
            </form>
            <div class="card">
                <div class="table-container">
                    <table>
                        <thead>
                            <tr>
                                <th>学号</th>
                                <th>姓名</th>
                                <th>性别</th>
                                <th>年龄</th>
                                <th>班级</th>
                                <th>院系</th>
                                <th>电话</th>
                                <th>操作</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach items="${list}" var="s">
                                <tr>
                                    <td>${s.studentNo}</td>
                                    <td>${s.name}</td>
                                    <td>${s.gender}</td>
                                    <td>${s.age}</td>
                                    <td>${s.className}</td>
                                    <td>${s.deptName}</td>
                                    <td>${s.phone}</td>
                                    <td class="actions">
                                        <a href="${pageContext.request.contextPath}/student/edit/${s.id}" class="btn btn-warning btn-sm">编辑</a>
                                        <a href="${pageContext.request.contextPath}/student/delete/${s.id}" class="btn btn-danger btn-sm" onclick="return confirm('确定删除该学生吗？')">删除</a>
                                    </td>
                                </tr>
                            </c:forEach>
                            <c:if test="${empty list}">
                                <tr>
                                    <td colspan="8" style="text-align:center;color:#999;padding:30px;">暂无数据</td>
                                </tr>
                            </c:if>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
        <div class="footer">&copy; 2026 教务管理系统. All Rights Reserved.</div>
    </div>
</div>
</body>
</html>
