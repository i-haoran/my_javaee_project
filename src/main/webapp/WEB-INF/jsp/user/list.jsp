<%@ page pageEncoding="UTF-8" %>
<%@ include file="../common/header.jsp" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>用户管理</title>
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
            <li><a href="${pageContext.request.contextPath}/student/list"><span class="icon">&#9997;</span><span>学生管理</span></a></li>
            <li><a href="${pageContext.request.contextPath}/teacher/list"><span class="icon">&#9997;</span><span>教师管理</span></a></li>
            <li><a href="${pageContext.request.contextPath}/course/list"><span class="icon">&#9997;</span><span>课程管理</span></a></li>
            <li><a href="${pageContext.request.contextPath}/sc/list"><span class="icon">&#9997;</span><span>选课管理</span></a></li>
            <li><a href="${pageContext.request.contextPath}/dept/list"><span class="icon">&#9997;</span><span>院系管理</span></a></li>
            <li><a href="${pageContext.request.contextPath}/user/list" class="active"><span class="icon">&#9997;</span><span>用户管理</span></a></li>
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
                <h2>用户管理</h2>
                <div class="actions">
                    <a href="${pageContext.request.contextPath}/user/add" class="btn btn-primary">添加用户</a>
                </div>
            </div>
            <c:if test="${not empty message}">
                <div class="alert alert-success">${message}</div>
            </c:if>
            <form class="search-bar" action="${pageContext.request.contextPath}/user/list" method="get">
                <label for="username">用户名：</label>
                <input type="text" id="username" name="username" class="form-control" placeholder="用户名" value="${param.username}">
                <label for="realName">姓名：</label>
                <input type="text" id="realName" name="realName" class="form-control" placeholder="姓名" value="${param.realName}">
                <button type="submit" class="btn btn-primary btn-sm">搜索</button>
            </form>
            <div class="card">
                <div class="table-container">
                    <table>
                        <thead>
                            <tr>
                                <th>用户名</th>
                                <th>姓名</th>
                                <th>角色</th>
                                <th>状态</th>
                                <th>操作</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach items="${list}" var="u">
                                <tr>
                                    <td>${u.username}</td>
                                    <td>${u.realName}</td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${u.role == 'ADMIN'}"><span class="badge badge-danger">管理员</span></c:when>
                                            <c:when test="${u.role == 'TEACHER'}"><span class="badge badge-success">教师</span></c:when>
                                            <c:when test="${u.role == 'STUDENT'}"><span class="badge badge-info">学生</span></c:when>
                                            <c:otherwise><span class="badge badge-default">${u.role}</span></c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>
                                        <c:if test="${u.status == 1}"><span class="badge badge-success">启用</span></c:if>
                                        <c:if test="${u.status == 0}"><span class="badge badge-danger">禁用</span></c:if>
                                    </td>
                                    <td class="actions">
                                        <a href="${pageContext.request.contextPath}/user/edit/${u.id}" class="btn btn-warning btn-sm">编辑</a>
                                        <a href="${pageContext.request.contextPath}/user/delete/${u.id}" class="btn btn-danger btn-sm" onclick="return confirm('确定删除该用户吗？')">删除</a>
                                    </td>
                                </tr>
                            </c:forEach>
                            <c:if test="${empty list}">
                                <tr>
                                    <td colspan="5" style="text-align:center;color:#999;padding:30px;">暂无数据</td>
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
