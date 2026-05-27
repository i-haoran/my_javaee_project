<%@ page pageEncoding="UTF-8" %>
<%@ include file="../common/header.jsp" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>编辑课程</title>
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
            <li><a href="${pageContext.request.contextPath}/course/list" class="active"><span class="icon">&#9997;</span><span>课程管理</span></a></li>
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
                <h2>编辑课程</h2>
                <div class="actions">
                    <a href="${pageContext.request.contextPath}/course/list" class="btn" style="background:#f0f0f0;color:#333;">返回列表</a>
                </div>
            </div>
            <div class="card">
                <form action="${pageContext.request.contextPath}/course/edit" method="post">
                    <input type="hidden" name="id" value="${course.id}">
                    <div class="form-row">
                        <div class="form-group">
                            <label for="courseNo">课程编号</label>
                            <input type="text" id="courseNo" name="courseNo" class="form-control" value="${course.courseNo}" required>
                        </div>
                        <div class="form-group">
                            <label for="name">课程名称</label>
                            <input type="text" id="name" name="name" class="form-control" value="${course.name}" required>
                        </div>
                    </div>
                    <div class="form-row">
                        <div class="form-group">
                            <label for="credit">学分</label>
                            <input type="number" id="credit" name="credit" class="form-control" step="0.5" min="0.5" max="10" value="${course.credit}" required>
                        </div>
                        <div class="form-group">
                            <label for="hours">学时</label>
                            <input type="number" id="hours" name="hours" class="form-control" min="1" value="${course.hours}" required>
                        </div>
                    </div>
                    <div class="form-row">
                        <div class="form-group">
                            <label for="type">类型</label>
                            <select id="type" name="type" class="form-control">
                                <option value="必修" ${course.type == '必修' ? 'selected' : ''}>必修</option>
                                <option value="选修" ${course.type == '选修' ? 'selected' : ''}>选修</option>
                            </select>
                        </div>
                        <div class="form-group">
                            <label for="teacherId">授课教师</label>
                            <select id="teacherId" name="teacherId" class="form-control">
                                <option value="">请选择</option>
                                <c:forEach items="${teacherList}" var="t">
                                    <option value="${t.id}" ${course.teacherId == t.id ? 'selected' : ''}>${t.name}</option>
                                </c:forEach>
                            </select>
                        </div>
                    </div>
                    <div class="form-row">
                        <div class="form-group">
                            <label for="deptId">院系</label>
                            <select id="deptId" name="deptId" class="form-control">
                                <option value="">请选择</option>
                                <c:forEach items="${deptList}" var="d">
                                    <option value="${d.id}" ${course.deptId == d.id ? 'selected' : ''}>${d.name}</option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="form-group">
                            <label for="maxStudents">最大选课人数</label>
                            <input type="number" id="maxStudents" name="maxStudents" class="form-control" min="1" value="${course.maxStudents}">
                        </div>
                    </div>
                    <div class="form-group">
                        <label for="description">课程描述</label>
                        <textarea id="description" name="description" class="form-control" rows="3">${course.description}</textarea>
                    </div>
                    <div class="form-actions">
                        <button type="submit" class="btn btn-primary">保存修改</button>
                        <a href="${pageContext.request.contextPath}/course/list" class="btn" style="background:#f0f0f0;color:#333;">取消</a>
                    </div>
                </form>
            </div>
        </div>
        <div class="footer">&copy; 2026 教务管理系统. All Rights Reserved.</div>
    </div>
</div>
</body>
</html>
