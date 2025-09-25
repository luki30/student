<%-- error.jsp --%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>错误页面</title>
    <style>
        .error-container {
            max-width: 600px;
            margin: 50px auto;
            padding: 30px;
            background: #fff8f8;
            border: 1px solid #ffcccc;
            border-radius: 8px;
            text-align: center;
        }
        .error-title {
            color: #d32f2f;
            font-size: 24px;
            margin-bottom: 20px;
        }
        .error-message {
            background: #ffebee;
            padding: 15px;
            border-radius: 4px;
            margin: 20px 0;
            text-align: left;
        }
        .home-link {
            display: inline-block;
            margin-top: 20px;
            padding: 10px 20px;
            background: #4e73df;
            color: white;
            text-decoration: none;
            border-radius: 4px;
        }
    </style>
</head>
<body>
<div class="error-container">
    <div class="error-title">系统发生错误</div>

    <div class="error-message">
        <p>${error}</p>
        <c:if test="${not empty message}">
            <hr>
            <p>错误详情: ${message}</p>
        </c:if>
    </div>

    <a href="<c:url value='/'/>" class="home-link">返回首页</a>
</div>
</body>
</html>