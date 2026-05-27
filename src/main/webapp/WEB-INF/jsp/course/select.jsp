<%@ page pageEncoding="UTF-8" %>
<%@ include file="../common/header.jsp" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>选课中心</title>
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
            <li><a href="${pageContext.request.contextPath}/course/select/list" class="active"><span class="icon">&#9997;</span><span>选课中心</span></a></li>
            <li><a href="${pageContext.request.contextPath}/sc/my"><span class="icon">&#9997;</span><span>我的课程</span></a></li>
            <li><a href="${pageContext.request.contextPath}/sc/grade"><span class="icon">&#9997;</span><span>成绩查询</span></a></li>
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
                <h2>选课中心</h2>
            </div>
            <c:if test="${not empty param.message}">
                <div class="alert alert-success">${param.message}</div>
            </c:if>
            <c:if test="${not empty message}">
                <div class="alert ${messageType == 'error' ? 'alert-danger' : 'alert-success'}">${message}</div>
            </c:if>
            <div class="card">
                <div class="card-header">可选课程列表</div>
                <div class="table-container">
                    <table>
                        <thead>
                            <tr>
                                <th>课程编号</th>
                                <th>课程名称</th>
                                <th>学分</th>
                                <th>学时</th>
                                <th>类型</th>
                                <th>授课教师</th>
                                <th>院系</th>
                                <th>操作</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach items="${list}" var="c">
                                <tr>
                                    <td>${c.courseNo}</td>
                                    <td>${c.name}</td>
                                    <td>${c.credit}</td>
                                    <td>${c.hours}</td>
                                    <td><span class="badge ${c.type == '必修' ? 'badge-success' : 'badge-info'}">${c.type}</span></td>
                                    <td>${c.teacherName}</td>
                                    <td>${c.deptName}</td>
                                    <td>
                                        <a href="${pageContext.request.contextPath}/course/select/${c.id}" class="btn btn-success btn-sm" onclick="return confirm('确定选课该课程吗？')">选课</a>
                                    </td>
                                </tr>
                            </c:forEach>
                            <c:if test="${empty list}">
                                <tr>
                                    <td colspan="8" style="text-align:center;color:#999;padding:30px;">暂无可选课程</td>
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
