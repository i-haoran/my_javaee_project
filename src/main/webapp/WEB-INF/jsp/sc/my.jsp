<%@ page pageEncoding="UTF-8" %>
<%@ include file="../common/header.jsp" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>我的课程</title>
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
            <li><a href="${pageContext.request.contextPath}/course/select/list"><span class="icon">&#9997;</span><span>选课中心</span></a></li>
            <li><a href="${pageContext.request.contextPath}/sc/my" class="active"><span class="icon">&#9997;</span><span>我的课程</span></a></li>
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
                <h2>我的课程</h2>
                <div class="actions">
                    <a href="${pageContext.request.contextPath}/course/select/list" class="btn btn-primary">选课中心</a>
                </div>
            </div>
            <c:if test="${not empty param.message}">
                <div class="alert alert-success">${param.message}</div>
            </c:if>
            <c:if test="${not empty message}">
                <div class="alert alert-success">${message}</div>
            </c:if>
            <div class="card">
                <div class="card-header">课程列表</div>
                <div class="table-container">
                    <table>
                        <thead>
                            <tr>
                                <th>课程名称</th>
                                <th>学分</th>
                                <th>教师</th>
                                <th>成绩</th>
                                <th>状态</th>
                                <th>操作</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach items="${list}" var="sc">
                                <tr>
                                    <td>${sc.courseName}</td>
                                    <td>${sc.credit} <c:if test="${empty sc.credit}">-</c:if></td>
                                    <td>${sc.teacherName} <c:if test="${empty sc.teacherName}">-</c:if></td>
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
                                            <a href="${pageContext.request.contextPath}/sc/drop/${sc.id}" class="btn btn-danger btn-sm" onclick="return confirm('确定退选该课程吗？')">退选</a>
                                        </c:if>
                                        <c:if test="${sc.status != '已选'}">
                                            <span style="color:#999;font-size:12px;">-</span>
                                        </c:if>
                                    </td>
                                </tr>
                            </c:forEach>
                            <c:if test="${empty list}">
                                <tr>
                                    <td colspan="6" style="text-align:center;color:#999;padding:30px;">暂无选课记录，请前往选课中心选课</td>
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
