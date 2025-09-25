<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<html>
<head>
    <title>${student.id == null ? '添加学生' : '编辑学生'}</title>
    <style>
        body { font-family: Arial, sans-serif; }
        .container { width: 60%; margin: 0 auto; }
        .form-group { margin-bottom: 15px; }
        label { display: block; margin-bottom: 5px; }
        input, select { width: 100%; padding: 8px; border: 1px solid #ddd; border-radius: 4px; }
        .error { color: red; font-size: 0.9em; }
        .btn { padding: 8px 15px; background-color: #4CAF50; color: white; border: none; border-radius: 4px; cursor: pointer; }
        .btn:hover { background-color: #45a049; }
        .btn-secondary { background-color: #f44336; }
        .btn-secondary:hover { background-color: #d32f2f; }
    </style>
</head>
<body>
<div class="container">
    <h1>${student.id == null ? '添加学生信息' : '编辑学生信息'}</h1>

    <%--@elvariable id="student" type="com.example.student.entity.Student"--%>
    <form:form method="post" action="${pageContext.request.contextPath}/students/save" modelAttribute="student">
        <form:hidden path="id"/>

        <div class="form-group">
            <label for="studentId">学号:</label>
            <form:input path="studentId" required="true"/>
            <form:errors path="studentId" cssClass="error"/>
        </div>

        <div class="form-group">
            <label for="name">姓名:</label>
            <form:input path="name" required="true"/>
            <form:errors path="name" cssClass="error"/>
        </div>

        <div class="form-group">
            <label for="gender">性别:</label>
            <form:select path="gender">
                <form:option value="">--请选择--</form:option>
                <form:option value="男">男</form:option>
                <form:option value="女">女</form:option>
            </form:select>
        </div>

        <div class="form-group">
            <label for="birthDate">出生日期:</label>
            <form:input type="date" path="birthDate"/>
            <form:errors path="birthDate" cssClass="error"/>
        </div>

        <div class="form-group">
            <label for="email">邮箱:</label>
            <form:input path="email"/>
            <form:errors path="email" cssClass="error"/>
        </div>

        <div class="form-group">
            <label for="phone">电话:</label>
            <form:input path="phone"/>
            <form:errors path="phone" cssClass="error"/>
        </div>

        <div class="form-group">
            <label for="major">专业:</label>
            <form:input path="major"/>
        </div>

        <div class="form-group">
            <label for="enrollmentDate">入学日期:</label>
            <form:input type="date" path="enrollmentDate"/>
        </div>

        <div class="form-group">
            <button type="submit" class="btn">保存</button>
            <a href="<c:url value='/students'/>" class="btn btn-secondary">取消</a>
        </div>
    </form:form>
</div>
</body>
</html>