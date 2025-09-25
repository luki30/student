<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>学生详情</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f8f9fa;
            color: #343a40;
            margin: 0;
            padding: 20px;
        }
        .container {
            max-width: 800px;
            margin: 30px auto;
            background: white;
            border-radius: 10px;
            box-shadow: 0 0 20px rgba(0,0,0,0.1);
            padding: 30px;
        }
        h1 {
            color: #2c3e50;
            margin-top: 0;
            padding-bottom: 15px;
            border-bottom: 1px solid #eaeaea;
            font-weight: 600;
        }
        .student-info {
            border: 1px solid #eaeaea;
            border-radius: 8px;
            padding: 25px;
            margin-top: 20px;
            background: #f8f9fc;
        }
        .info-row {
            display: flex;
            margin-bottom: 18px;
            padding-bottom: 18px;
            border-bottom: 1px dashed #eaeaea;
        }
        .info-row:last-child {
            margin-bottom: 0;
            padding-bottom: 0;
            border-bottom: none;
        }
        .info-label {
            width: 140px;
            font-weight: 600;
            color: #4e73df;
        }
        .info-value {
            flex: 1;
            color: #495057;
        }
        .actions {
            margin-top: 30px;
            display: flex;
            gap: 15px;
            padding-top: 20px;
            border-top: 1px solid #eaeaea;
        }
        .btn {
            padding: 10px 20px;
            text-decoration: none;
            border-radius: 6px;
            font-size: 16px;
            font-weight: 500;
            transition: all 0.3s;
        }
        .btn-primary {
            background-color: #4e73df;
            color: white;
        }
        .btn-primary:hover {
            background-color: #2e59d9;
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }
        .btn-secondary {
            background-color: #6c757d;
            color: white;
        }
        .btn-secondary:hover {
            background-color: #5a6268;
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }
        .section-title {
            font-size: 20px;
            color: #4e73df;
            margin: 25px 0 15px;
            font-weight: 600;
        }
    </style>
</head>
<body>
<div class="container">
    <h1>学生详情</h1>

    <div class="student-info">
        <div class="section-title">基本信息</div>
        <div class="info-row">
            <div class="info-label">学号:</div>
            <div class="info-value">${student.studentId}</div>
        </div>
        <div class="info-row">
            <div class="info-label">姓名:</div>
            <div class="info-value">${student.name}</div>
        </div>
        <div class="info-row">
            <div class="info-label">性别:</div>
            <div class="info-value">${student.gender}</div>
        </div>
        <div class="info-row">
            <div class="info-label">出生日期:</div>
            <div class="info-value">${student.birthDate}</div>
        </div>

        <div class="section-title">联系信息</div>
        <div class="info-row">
            <div class="info-label">邮箱:</div>
            <div class="info-value">${student.email}</div>
        </div>
        <div class="info-row">
            <div class="info-label">电话:</div>
            <div class="info-value">${student.phone}</div>
        </div>

        <div class="section-title">学业信息</div>
        <div class="info-row">
            <div class="info-label">专业:</div>
            <div class="info-value">${student.major}</div>
        </div>
        <div class="info-row">
            <div class="info-label">入学日期:</div>
            <div class="info-value">${student.enrollmentDate}</div>
        </div>

        <div class="section-title">系统信息</div>
        <div class="info-row">
            <div class="info-label">创建时间:</div>
            <div class="info-value">${student.createdAt}</div>
        </div>
        <div class="info-row">
            <div class="info-label">更新时间:</div>
            <div class="info-value">${student.updatedAt}</div>
        </div>
    </div>

    <div class="actions">
        <a href="<c:url value='/students/edit/${student.id}'/>" class="btn btn-primary">编辑</a>
        <a href="<c:url value='/students'/>" class="btn btn-secondary">返回列表</a>
    </div>
</div>
</body>
</html>