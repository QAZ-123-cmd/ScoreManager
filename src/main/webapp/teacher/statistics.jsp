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
    <title>成绩统计 - 成绩管理系统</title>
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
            <div class="page-title">成绩统计分析</div>

            <%-- 筛选条件 --%>
            <form class="form-inline" action="${pageContext.request.contextPath}/teacher/statistics" method="get">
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
                <button type="submit" class="btn btn-primary">📊 统 计</button>
            </form>

            <%-- 单次统计结果 --%>
            <c:if test="${stat != null}">
                <div style="color:#667eea;font-weight:bold;margin-bottom:15px;">
                    ${selectedClassName} / ${selectedCourseName}
                </div>
                <div class="stat-grid">
                    <div class="stat-item">
                        <div class="stat-num">${stat.totalCount}</div>
                        <div class="stat-label">参考人数</div>
                    </div>
                    <div class="stat-item">
                        <div class="stat-num">
                            <c:choose>
                                <c:when test="${stat.avgScore != null}">
                                    <c:out value="${'%.2f'.formatted(stat.avgScore)}"/>
                                </c:when>
                                <c:otherwise>-</c:otherwise>
                            </c:choose>
                        </div>
                        <div class="stat-label">平均分</div>
                    </div>
                    <div class="stat-item">
                        <div class="stat-num" style="color:#27ae60;">
                            <c:choose>
                                <c:when test="${stat.passRate != null}">
                                    <c:out value="${'%.1f'.formatted(stat.passRate)}"/>%
                                </c:when>
                                <c:otherwise>-</c:otherwise>
                            </c:choose>
                        </div>
                        <div class="stat-label">及格率</div>
                    </div>
                    <div class="stat-item">
                        <div class="stat-num" style="color:#e67e22;">
                            <c:choose>
                                <c:when test="${stat.maxScore != null}">${stat.maxScore}</c:when>
                                <c:otherwise>-</c:otherwise>
                            </c:choose>
                        </div>
                        <div class="stat-label">最高分</div>
                    </div>
                    <div class="stat-item">
                        <div class="stat-num" style="color:#e74c3c;">
                            <c:choose>
                                <c:when test="${stat.minScore != null}">${stat.minScore}</c:when>
                                <c:otherwise>-</c:otherwise>
                            </c:choose>
                        </div>
                        <div class="stat-label">最低分</div>
                    </div>
                </div>
            </c:if>

            <%-- 全部交叉统计表 --%>
            <div class="card">
                <div style="font-weight:bold;margin-bottom:15px;color:#333;">📋 全部班级 × 课程统计总览</div>
                <table>
                    <thead>
                    <tr>
                        <th>班级</th>
                        <th>课程</th>
                        <th width="100">参考人数</th>
                        <th width="120">平均分</th>
                        <th width="120">及格率</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach items="${allStats}" var="row">
                        <tr>
                            <td>${row.className}</td>
                            <td>${row.courseName}</td>
                            <td>${row.totalCount}</td>
                            <td>
                                <c:choose>
                                    <c:when test="${row.avgScore != null && row.totalCount > 0}">
                                        <c:out value="${'%.2f'.formatted(row.avgScore)}"/>
                                    </c:when>
                                    <c:otherwise style="color:#999;">暂无数据</c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                <c:choose>
                                    <c:when test="${row.passRate != null && row.totalCount > 0}">
                                        <c:out value="${'%.1f'.formatted(row.passRate)}"/>%
                                    </c:when>
                                    <c:otherwise style="color:#999;">暂无数据</c:otherwise>
                                </c:choose>
                            </td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>
</body>
</html>
