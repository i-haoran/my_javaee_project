<%@ page pageEncoding="UTF-8" %>
<%@ include file="../common/header.jsp" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>个人信息</title>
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
            <li><a href="${pageContext.request.contextPath}/user/profile" class="active"><span class="icon">&#9881;</span><span>个人信息</span></a></li>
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
                <h2>个人信息</h2>
            </div>
            <div class="card" style="max-width:600px;">
                <div class="card-header">账号信息</div>
                <table class="info-table">
                    <tr><td style="width:120px;font-weight:bold;">用户名</td><td>${userInfo.username}</td></tr>
                    <tr><td style="font-weight:bold;">姓名</td><td>${userInfo.realName}</td></tr>
                    <tr><td style="font-weight:bold;">角色</td>
                        <td>${userInfo.role == 'ADMIN' ? '管理员' : userInfo.role == 'TEACHER' ? '教师' : '学生'}</td></tr>
                </table>
            </div>
            <c:if test="${sessionScope.user.role == 'STUDENT' && not empty detail}">
                <div class="card" style="max-width:600px;margin-top:20px;">
                    <div class="card-header">学生信息</div>
                    <form action="${pageContext.request.contextPath}/user/profile" method="post">
                        <table class="info-table">
                            <tr><td style="width:120px;font-weight:bold;">学号</td><td>${detail.studentNo}</td></tr>
                            <tr><td style="font-weight:bold;">姓名</td><td>${detail.name}</td></tr>
                            <tr><td style="font-weight:bold;">性别</td>
                                <td>
                                    <select name="gender" class="form-control" style="width:120px;">
                                        <option value="男" ${detail.gender == '男' ? 'selected' : ''}>男</option>
                                        <option value="女" ${detail.gender == '女' ? 'selected' : ''}>女</option>
                                    </select>
                                </td>
                            </tr>
                            <tr><td style="font-weight:bold;">年龄</td>
                                <td><input type="number" name="age" class="form-control" style="width:120px;" value="${detail.age}"></td>
                            </tr>
                            <tr><td style="font-weight:bold;">班级</td><td>${detail.className}</td></tr>
                            <tr><td style="font-weight:bold;">院系</td><td>${detail.deptName}</td></tr>
                            <tr><td style="font-weight:bold;">电话</td>
                                <td><input type="text" name="phone" class="form-control" style="width:250px;" value="${detail.phone}"></td>
                            </tr>
                            <tr><td style="font-weight:bold;">邮箱</td>
                                <td><input type="email" name="email" class="form-control" style="width:250px;" value="${detail.email}"></td>
                            </tr>
                            <tr><td style="font-weight:bold;">地址</td>
                                <td><input type="text" name="address" class="form-control" style="width:300px;" value="${detail.address}"></td>
                            </tr>
                        </table>
                        <div class="form-actions" style="padding:15px;">
                            <button type="submit" class="btn btn-primary">保存修改</button>
                        </div>
                    </form>
                </div>
            </c:if>
            <c:if test="${sessionScope.user.role == 'TEACHER' && not empty detail}">
                <div class="card" style="max-width:600px;margin-top:20px;">
                    <div class="card-header">教师信息</div>
                    <form action="${pageContext.request.contextPath}/user/profile" method="post">
                        <table class="info-table">
                            <tr><td style="width:120px;font-weight:bold;">工号</td><td>${detail.teacherNo}</td></tr>
                            <tr><td style="font-weight:bold;">姓名</td><td>${detail.name}</td></tr>
                            <tr><td style="font-weight:bold;">性别</td>
                                <td>
                                    <select name="gender" class="form-control" style="width:120px;">
                                        <option value="男" ${detail.gender == '男' ? 'selected' : ''}>男</option>
                                        <option value="女" ${detail.gender == '女' ? 'selected' : ''}>女</option>
                                    </select>
                                </td>
                            </tr>
                            <tr><td style="font-weight:bold;">职称</td><td>${detail.title}</td></tr>
                            <tr><td style="font-weight:bold;">院系</td><td>${detail.deptName}</td></tr>
                            <tr><td style="font-weight:bold;">电话</td>
                                <td><input type="text" name="phone" class="form-control" style="width:250px;" value="${detail.phone}"></td>
                            </tr>
                            <tr><td style="font-weight:bold;">邮箱</td>
                                <td><input type="email" name="email" class="form-control" style="width:250px;" value="${detail.email}"></td>
                            </tr>
                        </table>
                        <div class="form-actions" style="padding:15px;">
                            <button type="submit" class="btn btn-primary">保存修改</button>
                        </div>
                    </form>
                </div>
            </c:if>
        </div>
        <div class="footer">&copy; 2026 教务管理系统. All Rights Reserved.</div>
    </div>
</div>
</body>
</html>