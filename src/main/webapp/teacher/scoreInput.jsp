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
    <title>成绩录入 - 成绩管理系统</title>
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
            <div class="page-title">成绩录入</div>

            <%-- 保存成功提示 --%>
            <c:if test="${param.msg != null}">
                <div class="alert alert-success">${param.msg}</div>
            </c:if>

            <%-- 筛选条件 --%>
            <form class="form-inline" action="${pageContext.request.contextPath}/teacher/scoreInput" method="get">
                <label>班级:</label>
                <select name="classId" required>
                    <option value="">请选择班级</option>
                    <c:forEach items="${classes}" var="clazz">
                        <option value="${clazz.id}" ${selectedClassId == clazz.id ? 'selected' : ''}>${clazz.className}</option>
                    </c:forEach>
                </select>
                <label>课程:</label>
                <select name="courseId" required>
                    <option value="">请选择课程</option>
                    <c:forEach items="${courses}" var="course">
                        <option value="${course.id}" ${selectedCourseId == course.id ? 'selected' : ''}>${course.courseName}</option>
                    </c:forEach>
                </select>
                <button type="submit" class="btn btn-primary">查 询</button>
            </form>

            <%-- 成绩录入表格 --%>
            <c:if test="${selectedClassId != null && selectedCourseId != null}">
                <div class="card">
                    <div style="margin-bottom:15px;color:#667eea;font-weight:bold;">
                        当前: ${selectedClassName} / ${selectedCourseName}
                    </div>
                    <form action="${pageContext.request.contextPath}/teacher/scoreSave" method="post">
                        <input type="hidden" name="classId" value="${selectedClassId}">
                        <input type="hidden" name="courseId" value="${selectedCourseId}">
                        <table>
                            <thead>
                            <tr>
                                <th width="80">序号</th>
                                <th>学号</th>
                                <th>姓名</th>
                                <th width="150">成绩 (0-100)</th>
                                <th width="100">状态</th>
                            </tr>
                            </thead>
                            <tbody>
                            <c:forEach items="${scores}" var="s" varStatus="vs">
                                <tr>
                                    <td>${vs.count}</td>
                                    <td>${s.username}</td>
                                    <td>${s.studentName}</td>
                                    <td>
                                        <input type="number" step="0.1" min="0" max="100"
                                               class="score-input"
                                               name="score_${s.userId}"
                                               value="${s.score != null ? s.score : ''}"
                                               placeholder="未录入">
                                    </td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${s.score == null}">
                                                <span style="color:#999;">未录入</span>
                                            </c:when>
                                            <c:when test="${s.score >= 60}">
                                                <span class="tag-pass">及格</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="tag-fail">不及格</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                </tr>
                            </c:forEach>
                            <c:if test="${empty scores}">
                                <tr><td colspan="5" style="text-align:center;color:#999;">该班级暂无可录入的学生</td></tr>
                            </c:if>
                            </tbody>
                        </table>
                        <c:if test="${not empty scores}">
                            <div style="margin-top:20px;text-align:right;">
                                <button type="submit" class="btn btn-success">💾 保 存 成 绩</button>
                            </div>
                        </c:if>
                    </form>
                </div>
            </c:if>

            <c:if test="${selectedClassId == null || selectedCourseId == null}">
                <div class="alert alert-info">请先选择班级和课程, 点击"查询"按钮后进行成绩录入</div>
            </c:if>
        </div>
    </div>
</div>
</body>
</html>
