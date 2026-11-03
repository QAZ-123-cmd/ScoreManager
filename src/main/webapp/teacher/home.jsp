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
    <title>教师首页 - 成绩管理系统</title>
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
            <div class="page-title">教师工作台</div>

            <div class="menu-grid">
                <a href="${pageContext.request.contextPath}/teacher/classes" class="menu-card">
                    <div class="icon">🏫</div>
                    <div class="title">班级管理</div>
                    <div class="desc">查看所有班级信息</div>
                </a>
                <a href="${pageContext.request.contextPath}/teacher/students" class="menu-card">
                    <div class="icon">👥</div>
                    <div class="title">学生管理</div>
                    <div class="desc">按班级筛选学生列表</div>
                </a>
                <a href="${pageContext.request.contextPath}/teacher/scoreInput" class="menu-card">
                    <div class="icon">✏️</div>
                    <div class="title">成绩录入</div>
                    <div class="desc">选择班级课程录入成绩</div>
                </a>
                <a href="${pageContext.request.contextPath}/teacher/statistics" class="menu-card">
                    <div class="icon">📊</div>
                    <div class="title">成绩统计</div>
                    <div class="desc">平均分、及格率、最高最低分</div>
                </a>
            </div>
        </div>
    </div>
</div>
</body>
</html>
