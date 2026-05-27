<%@ page pageEncoding="UTF-8" %>
<%@ include file="../common/header.jsp" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>编辑学生</title>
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
                <h2>编辑学生</h2>
                <div class="actions">
                    <a href="${pageContext.request.contextPath}/student/list" class="btn" style="background:#f0f0f0;color:#333;">返回列表</a>
                </div>
            </div>
            <div class="card">
                <form action="${pageContext.request.contextPath}/student/edit" method="post">
                    <input type="hidden" name="id" value="${student.id}">
                    <div class="form-row">
                        <div class="form-group">
                            <label for="studentNo">学号</label>
                            <input type="text" id="studentNo" name="studentNo" class="form-control" value="${student.studentNo}" required>
                        </div>
                        <div class="form-group">
                            <label for="name">姓名</label>
                            <input type="text" id="name" name="name" class="form-control" value="${student.name}" required>
                        </div>
                    </div>
                    <div class="form-row">
                        <div class="form-group">
                            <label for="gender">性别</label>
                            <select id="gender" name="gender" class="form-control">
                                <option value="">请选择</option>
                                <option value="男" ${student.gender == '男' ? 'selected' : ''}>男</option>
                                <option value="女" ${student.gender == '女' ? 'selected' : ''}>女</option>
                            </select>
                        </div>
                        <div class="form-group">
                            <label for="age">年龄</label>
                            <input type="number" id="age" name="age" class="form-control" value="${student.age}" min="1" max="100">
                        </div>
                    </div>
                    <div class="form-row">
                        <div class="form-group">
                            <label for="className">班级</label>
                            <input type="text" id="className" name="className" class="form-control" value="${student.className}">
                        </div>
                        <div class="form-group">
                            <label for="deptId">院系</label>
                            <select id="deptId" name="deptId" class="form-control">
                                <option value="">请选择</option>
                                <c:forEach items="${deptList}" var="d">
                                    <option value="${d.id}" ${student.deptId == d.id ? 'selected' : ''}>${d.name}</option>
                                </c:forEach>
                            </select>
                        </div>
                    </div>
                    <div class="form-row">
                        <div class="form-group">
                            <label for="phone">电话</label>
                            <input type="text" id="phone" name="phone" class="form-control" value="${student.phone}">
                        </div>
                        <div class="form-group">
                            <label for="email">邮箱</label>
                            <input type="email" id="email" name="email" class="form-control" value="${student.email}">
                        </div>
                    </div>
                    <div class="form-group">
                        <label for="address">地址</label>
                        <input type="text" id="address" name="address" class="form-control" value="${student.address}">
                    </div>
                    <div class="form-actions">
                        <button type="submit" class="btn btn-primary">保存修改</button>
                        <a href="${pageContext.request.contextPath}/student/list" class="btn" style="background:#f0f0f0;color:#333;">取消</a>
                    </div>
                </form>
            </div>
        </div>
        <div class="footer">&copy; 2026 教务管理系统. All Rights Reserved.</div>
    </div>
</div>
</body>
</html>
