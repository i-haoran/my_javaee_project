<%@ page pageEncoding="UTF-8" %>
<%@ include file="../common/header.jsp" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>课程选课学生</title>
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
            <li><a href="${pageContext.request.contextPath}/course/list"><span class="icon">&#9997;</span><span>课程管理</span></a></li>
            <li><a href="${pageContext.request.contextPath}/sc/list"><span class="icon">&#9997;</span><span>成绩管理</span></a></li>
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
                <h2>课程选课学生</h2>
                <div class="actions">
                    <a href="${pageContext.request.contextPath}/course/list" class="btn" style="background:#f0f0f0;color:#333;">返回</a>
                </div>
            </div>
            <c:if test="${not empty message}">
                <div class="alert alert-success">${message}</div>
            </c:if>
            <div class="card">
                <div class="card-header">学生列表</div>
                <div class="table-container">
                    <table>
                        <thead>
                            <tr>
                                <th>学号</th>
                                <th>姓名</th>
                                <th>成绩</th>
                                <th>状态</th>
                                <th>操作</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach items="${list}" var="sc">
                                <tr>
                                    <td>${sc.studentNo}</td>
                                    <td>${sc.studentName}</td>
                                    <td>
                                        <c:if test="${not empty sc.score}">${sc.score}</c:if>
                                        <c:if test="${empty sc.score}">-</c:if>
                                    </td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${sc.status == '已修'}"><span class="badge badge-success">已修</span></c:when>
                                            <c:when test="${sc.status == '已选'}"><span class="badge badge-info">已选</span></c:when>
                                            <c:when test="${sc.status == '退选'}"><span class="badge badge-danger">退选</span></c:when>
                                            <c:otherwise><span class="badge badge-default">${sc.status}</span></c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>
                                        <c:if test="${sc.status == '已选'}">
                                            <form action="${pageContext.request.contextPath}/sc/score" method="post" style="display:flex;gap:6px;align-items:center;">
                                                <input type="hidden" name="id" value="${sc.id}">
                                                <input type="hidden" name="courseId" value="${sc.courseId}">
                                                <input type="number" name="score" class="form-control" style="width:80px;padding:4px 8px;font-size:12px;" step="0.5" min="0" max="100" placeholder="成绩" required>
                                                <button type="submit" class="btn btn-success btn-sm">录入</button>
                                            </form>
                                        </c:if>
                                        <c:if test="${sc.status != '已选'}">
                                            <span style="color:#999;font-size:12px;">不可操作</span>
                                        </c:if>
                                    </td>
                                </tr>
                            </c:forEach>
                            <c:if test="${empty list}">
                                <tr>
                                    <td colspan="5" style="text-align:center;color:#999;padding:30px;">暂无学生选课</td>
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
