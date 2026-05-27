<%@ page pageEncoding="UTF-8" %>
<%@ include file="../common/header.jsp" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>编辑用户</title>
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
                <h2>编辑用户</h2>
                <div class="actions">
                    <a href="${pageContext.request.contextPath}/user/list" class="btn" style="background:#f0f0f0;color:#333;">返回列表</a>
                </div>
            </div>
            <div class="card">
                <form action="${pageContext.request.contextPath}/user/edit" method="post">
                    <input type="hidden" name="id" value="${user.id}">
                    <div class="form-row">
                        <div class="form-group">
                            <label for="username">用户名</label>
                            <input type="text" id="username" name="username" class="form-control" value="${user.username}" required>
                        </div>
                        <div class="form-group">
                            <label for="realName">姓名</label>
                            <input type="text" id="realName" name="realName" class="form-control" value="${user.realName}" required>
                        </div>
                    </div>
                    <div class="form-row">
                        <div class="form-group">
                            <label for="role">角色</label>
                            <select id="role" name="role" class="form-control">
                                <option value="STUDENT" ${user.role == 'STUDENT' ? 'selected' : ''}>学生</option>
                                <option value="TEACHER" ${user.role == 'TEACHER' ? 'selected' : ''}>教师</option>
                                <option value="ADMIN" ${user.role == 'ADMIN' ? 'selected' : ''}>管理员</option>
                            </select>
                        </div>
                        <div class="form-group">
                            <label for="status">状态</label>
                            <select id="status" name="status" class="form-control">
                                <option value="1" ${user.status == 1 ? 'selected' : ''}>启用</option>
                                <option value="0" ${user.status == 0 ? 'selected' : ''}>禁用</option>
                            </select>
                        </div>
                    </div>
                    <div class="form-actions">
                        <button type="submit" class="btn btn-primary">保存修改</button>
                        <a href="${pageContext.request.contextPath}/user/list" class="btn" style="background:#f0f0f0;color:#333;">取消</a>
                    </div>
                </form>
            </div>
        </div>
        <div class="footer">&copy; 2026 教务管理系统. All Rights Reserved.</div>
    </div>
</div>
</body>
</html>
