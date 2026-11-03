<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="/WEB-INF/views/common.jsp" %>
<%
    User loginUser = (User) session.getAttribute("loginUser");
    if (loginUser == null || !"student".equals(loginUser.getRole())) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <title>学生首页 - 成绩管理系统</title>
</head>
<body>
<div class="layout">
    <%@ include file="/WEB-INF/views/student/sidebar.jsp" %>
    <div class="main">
        <div class="topbar">
            <div class="welcome">欢迎你, <strong>${sessionScope.loginUser.name}</strong>
                <span style="margin-left:10px;color:#888;">学号: ${sessionScope.loginUser.username}</span>
                <span style="margin-left:10px;color:#888;">班级: ${sessionScope.loginUser.className}</span>
            </div>
            <a href="${pageContext.request.contextPath}/logout" class="logout">退出登录</a>
        </div>
        <div class="content">
            <div class="page-title">学生工作台</div>

            <div class="menu-grid">
                <a href="${pageContext.request.contextPath}/student/myScore" class="menu-card">
                    <div class="icon">📖</div>
                    <div class="title">查询我的成绩</div>
                    <div class="desc">查看所有课程的成绩明细</div>
                </a>
                <a href="${pageContext.request.contextPath}/student/myScore" class="menu-card">
                    <div class="icon">📊</div>
                    <div class="title">成绩分析</div>
                    <div class="desc">平均分、及格情况一览</div>
                </a>
            </div>
        </div>
    </div>
</div>
</body>
</html>
