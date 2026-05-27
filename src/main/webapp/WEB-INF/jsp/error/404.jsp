<%@ page pageEncoding="UTF-8" %>
<%@ include file="../common/header.jsp" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>404 - 页面未找到</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css">
</head>
<body>
<div class="error-page">
    <div>
        <div class="error-code">404</div>
        <div class="error-message">抱歉，您访问的页面不存在</div>
        <p style="color:#999;margin-bottom:24px;">请检查网址是否正确，或返回首页</p>
        <a href="${pageContext.request.contextPath}/index" class="btn btn-primary">返回首页</a>
    </div>
</div>
</body>
</html>
