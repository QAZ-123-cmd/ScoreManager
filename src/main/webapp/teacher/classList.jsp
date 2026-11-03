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
    <title>班级管理 - 成绩管理系统</title>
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
            <div class="page-title">班级列表</div>

            <div class="card">
                <table>
                    <thead>
                    <tr>
                        <th width="80">序号</th>
                        <th>班级名称</th>
                        <th width="200">操作</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach items="${classes}" var="clazz" varStatus="vs">
                        <tr>
                            <td>${vs.count}</td>
                            <td>${clazz.className}</td>
                            <td>
                                <a href="${pageContext.request.contextPath}/teacher/students?classId=${clazz.id}" class="btn btn-primary">查看学生</a>
                                <a href="${pageContext.request.contextPath}/teacher/scoreInput?classId=${clazz.id}" class="btn btn-success">录入成绩</a>
                            </td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty classes}">
                        <tr><td colspan="3" style="text-align:center;color:#999;">暂无班级数据</td></tr>
                    </c:if>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>
</body>
</html>
