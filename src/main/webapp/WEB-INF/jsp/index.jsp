<%@ page pageEncoding="UTF-8" %>
<%@ include file="common/header.jsp" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>教务管理系统</title>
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
            <li><a href="${pageContext.request.contextPath}/index" class="active"><span class="icon">&#9751;</span><span>首页</span></a></li>
            <c:if test="${sessionScope.user.role == 'ADMIN'}">
                <li><a href="${pageContext.request.contextPath}/student/list"><span class="icon">&#9997;</span><span>学生管理</span></a></li>
                <li><a href="${pageContext.request.contextPath}/teacher/list"><span class="icon">&#9997;</span><span>教师管理</span></a></li>
                <li><a href="${pageContext.request.contextPath}/course/list"><span class="icon">&#9997;</span><span>课程管理</span></a></li>
                <li><a href="${pageContext.request.contextPath}/sc/list"><span class="icon">&#9997;</span><span>选课管理</span></a></li>
                <li><a href="${pageContext.request.contextPath}/dept/list"><span class="icon">&#9997;</span><span>院系管理</span></a></li>
                <li><a href="${pageContext.request.contextPath}/user/list"><span class="icon">&#9997;</span><span>用户管理</span></a></li>
            </c:if>
            <c:if test="${sessionScope.user.role == 'TEACHER'}">
                <li><a href="${pageContext.request.contextPath}/course/list"><span class="icon">&#9997;</span><span>课程管理</span></a></li>
                <li><a href="${pageContext.request.contextPath}/sc/list"><span class="icon">&#9997;</span><span>成绩管理</span></a></li>
            </c:if>
            <c:if test="${sessionScope.user.role == 'STUDENT'}">
                <li><a href="${pageContext.request.contextPath}/course/select/list"><span class="icon">&#9997;</span><span>选课中心</span></a></li>
                <li><a href="${pageContext.request.contextPath}/sc/my"><span class="icon">&#9997;</span><span>我的课程</span></a></li>
                <li><a href="${pageContext.request.contextPath}/sc/grade"><span class="icon">&#9997;</span><span>成绩查询</span></a></li>
            </c:if>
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
            <div class="welcome-message">欢迎使用教务管理系统</div>
            <div class="welcome-desc">您好，${sessionScope.user.realName}！请选择您要进行的操作。</div>
            <div class="summary-cards">
                <c:if test="${sessionScope.user.role == 'ADMIN'}">
                    <div class="summary-card blue">
                        <div class="number">${studentCount != null ? studentCount : 0}</div>
                        <div class="label">学生总数</div>
                    </div>
                    <div class="summary-card green">
                        <div class="number">${teacherCount != null ? teacherCount : 0}</div>
                        <div class="label">教师总数</div>
                    </div>
                    <div class="summary-card orange">
                        <div class="number">${courseCount != null ? courseCount : 0}</div>
                        <div class="label">课程总数</div>
                    </div>
                    <div class="summary-card purple">
                        <div class="number">${deptCount != null ? deptCount : 0}</div>
                        <div class="label">院系总数</div>
                    </div>
                </c:if>
                <c:if test="${sessionScope.user.role == 'TEACHER'}">
                    <div class="summary-card blue">
                        <div class="number">-</div>
                        <div class="label">欢迎使用</div>
                    </div>
                </c:if>
                <c:if test="${sessionScope.user.role == 'STUDENT'}">
                    <div class="summary-card blue">
                        <div class="number">-</div>
                        <div class="label">欢迎使用</div>
                    </div>
                </c:if>
            </div>
        </div>
        <div class="footer">&copy; 2026 教务管理系统. All Rights Reserved.</div>
    </div>
</div>
</body>
</html>
