<%@ page pageEncoding="UTF-8" %>
<%@ include file="../common/header.jsp" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>500 - 服务器内部错误</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css">
</head>
<body>
<div class="error-page">
    <div>
        <div class="error-code">500</div>
        <div class="error-message">服务器内部错误</div>
        <p style="color:#999;margin-bottom:24px;">抱歉，服务器遇到了问题，请稍后重试或联系管理员</p>
        <a href="${pageContext.request.contextPath}/index" class="btn btn-primary">返回首页</a>
    </div>
</div>
</body>
</html>
