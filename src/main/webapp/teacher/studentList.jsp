<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="/WEB-INF/views/common.jsp" %>
<%
    User loginUser = (User) session.getAttribute("loginUser");
    if (loginUser == null || !"teacher".equals(loginUser.getRole())) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <title>学生管理 - 成绩管理系统</title>
</head>
<body>
<div class="layout">
    <%@ include file="/WEB-INF/views/teacher/sidebar.jsp" %>
    <div class="main">
        <div class="topbar">
            <div class="welcome">欢迎, <strong>${sessionScope.loginUser.name}</strong> 老师</div>
            <a href="${pageContext.request.contextPath}/logout" class="logout">退出登录</a>
        </div>
        <div class="content">
            <div class="page-title">学生列表</div>

            <form class="form-inline" action="${pageContext.request.contextPath}/teacher/students" method="get">
                <label>班级:</label>
                <select name="classId">
                    <option value="">全部班级</option>
                    <c:forEach items="${classes}" var="clazz">
                        <option value="${clazz.id}" ${selectedClassId == clazz.id ? 'selected' : ''}>${clazz.className}</option>
                    </c:forEach>
                </select>
                <button type="submit" class="btn btn-primary">查询</button>
            </form>

            <div class="card">
                <table>
                    <thead>
                    <tr>
                        <th width="80">序号</th>
                        <th>学号</th>
                        <th>姓名</th>
                        <th>班级</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach items="${students}" var="stu" varStatus="vs">
                        <tr>
                            <td>${vs.count}</td>
                            <td>${stu.username}</td>
                            <td>${stu.name}</td>
                            <td>${stu.className}</td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty students}">
                        <tr><td colspan="4" style="text-align:center;color:#999;">暂无学生数据</td></tr>
                    </c:if>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>
</body>
</html>
