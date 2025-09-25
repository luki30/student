<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>学生信息管理系统</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f8f9fa;
            color: #343a40;
            margin: 0;
            padding: 20px;
        }
        .container {
            max-width: 1200px;
            margin: 0 auto;
            background: white;
            border-radius: 10px;
            box-shadow: 0 0 20px rgba(0,0,0,0.1);
            padding: 25px;
        }
        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 25px;
            padding-bottom: 15px;
            border-bottom: 1px solid #eaeaea;
        }
        .header h1 {
            margin: 0;
            color: #2c3e50;
            font-weight: 600;
        }
        .search-form {
            display: flex;
            gap: 12px;
            margin-bottom: 25px;
            align-items: center;
        }
        .search-form input[type="text"] {
            padding: 10px 15px;
            border: 1px solid #ced4da;
            border-radius: 6px;
            width: 320px;
            font-size: 16px;
            transition: border-color 0.3s;
        }
        .search-form input[type="text"]:focus {
            border-color: #4e73df;
            outline: none;
            box-shadow: 0 0 0 3px rgba(78, 115, 223, 0.15);
        }
        table {
            width: 100%;
            border-collapse: separate;
            border-spacing: 0;
            margin-top: 20px;
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 1px 3px rgba(0,0,0,0.08);
        }
        th {
            background-color: #4e73df;
            color: white;
            font-weight: 600;
            padding: 14px 12px;
            text-align: left;
        }
        td {
            padding: 12px;
            border-bottom: 1px solid #eaeaea;
            transition: background-color 0.2s;
        }
        tr:not(:first-child):hover td {
            background-color: #f8f9fc;
        }
        tr:nth-child(even) {
            background-color: #f8f9fc;
        }
        .btn {
            padding: 7px 14px;
            text-decoration: none;
            border-radius: 5px;
            font-size: 14px;
            font-weight: 500;
            display: inline-block;
            text-align: center;
            transition: all 0.3s;
            border: none;
            cursor: pointer;
            margin-right: 5px;
        }
        .btn-primary {
            background-color: #4e73df;
            color: white;
        }
        .btn-primary:hover {
            background-color: #2e59d9;
            transform: translateY(-1px);
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }
        .btn-success {
            background-color: #1cc88a;
            color: white;
        }
        .btn-success:hover {
            background-color: #17a673;
            transform: translateY(-1px);
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }
        .btn-danger {
            background-color: #e74a3b;
            color: white;
        }
        .btn-danger:hover {
            background-color: #c03527;
            transform: translateY(-1px);
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }
        .btn-secondary {
            background-color: #6c757d;
            color: white;
        }
        .btn-secondary:hover {
            background-color: #5a6268;
            transform: translateY(-1px);
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }
        .btn-group {
            display: flex;
            gap: 8px;
        }
        .no-students {
            text-align: center;
            padding: 30px;
            color: #6c757d;
            font-style: italic;
        }
    </style>
</head>
<body>
<div class="container">
    <div class="header">
        <h1>学生信息列表</h1>
        <div class="header-buttons">
            <a href="<c:url value='/students/new'/>" class="btn btn-success">添加新学生</a>
            <a href="<c:url value='/logout'/>" class="btn btn-secondary">退出</a>
        </div>
    </div>

    <form action="<c:url value='/students/search'/>" method="get" class="search-form">
        <input type="text" name="keyword" placeholder="输入姓名搜索..." value="${param.keyword}">
        <button type="submit" class="btn btn-primary">搜索</button>
        <c:if test="${not empty param.keyword}">
            <a href="<c:url value='/students'/>" class="btn btn-secondary">清除搜索</a>
        </c:if>
    </form>

    <table>
        <thead>
        <tr>
            <th>学号</th>
            <th>姓名</th>
            <th>性别</th>
            <th>专业</th>
            <th>入学日期</th>
            <th>操作</th>
        </tr>
        </thead>
        <tbody>
        <c:choose>
            <c:when test="${empty students}">
                <tr>
                    <td colspan="6" class="no-students">没有找到学生信息</td>
                </tr>
            </c:when>
            <c:otherwise>
                <c:forEach items="${students}" var="student">
                    <tr>
                        <td>${student.studentId}</td>
                        <td>${student.name}</td>
                        <td>${student.gender}</td>
                        <td>${student.major}</td>
                        <td>${student.enrollmentDate}</td>
                        <td>
                            <div class="btn-group">
                                <a href="<c:url value='/students/${student.id}'/>" class="btn btn-primary">查看</a>
                                <a href="<c:url value='/students/edit/${student.id}'/>" class="btn btn-success">编辑</a>
                                <a href="<c:url value='/students/delete/${student.id}'/>" class="btn btn-danger"
                                   onclick="return confirm('确定要删除该学生吗？')">删除</a>
                            </div>
                        </td>
                    </tr>
                </c:forEach>
            </c:otherwise>
        </c:choose>
        </tbody>
    </table>
</div>
</body>
</html>