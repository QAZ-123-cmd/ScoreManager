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
    <title>我的成绩 - 成绩管理系统</title>
</head>
<body>
<div class="layout">
    <%@ include file="/WEB-INF/views/student/sidebar.jsp" %>
    <div class="main">
        <div class="topbar">
            <div class="welcome">欢迎你, <strong>${sessionScope.loginUser.name}</strong>
                <span style="margin-left:10px;color:#888;">班级: ${sessionScope.loginUser.className}</span>
            </div>
            <a href="${pageContext.request.contextPath}/logout" class="logout">退出登录</a>
        </div>
        <div class="content">
            <div class="page-title">我的成绩</div>

            <%-- 统计卡片 --%>
            <c:if test="${not empty scores}">
                <%
                    // 计算平均分和及格率的Java逻辑
                    java.util.List<com.score.entity.Score> scoreList =
                        (java.util.List<com.score.entity.Score>) request.getAttribute("scores");
                    int total = scoreList.size();
                    int passCount = 0;
                    double sum = 0;
                    for (com.score.entity.Score s : scoreList) {
                        if (s.getScore() != null) {
                            sum += s.getScore();
                            if (s.getScore() >= 60) passCount++;
                        }
                    }
                    double avg = total > 0 ? sum / total : 0;
                    double passRate = total > 0 ? (passCount * 100.0) / total : 0;
                    request.setAttribute("myTotal", total);
                    request.setAttribute("myPass", passCount);
                    request.setAttribute("myAvg", String.format("%.2f", avg));
                    request.setAttribute("myPassRate", String.format("%.1f", passRate));
                %>
                <div class="stat-grid">
                    <div class="stat-item">
                        <div class="stat-num">${myTotal}</div>
                        <div class="stat-label">已录入课程</div>
                    </div>
                    <div class="stat-item">
                        <div class="stat-num" style="color:#27ae60;">${myAvg}</div>
                        <div class="stat-label">平均分</div>
                    </div>
                    <div class="stat-item">
                        <div class="stat-num" style="color:#e67e22;">${myPass}/${myTotal}</div>
                        <div class="stat-label">及格数 / 总数</div>
                    </div>
                    <div class="stat-item">
                        <div class="stat-num" style="color:#667eea;">${myPassRate}%</div>
                        <div class="stat-label">及格率</div>
                    </div>
                </div>
            </c:if>

            <%-- 成绩明细 --%>
            <div class="card">
                <table>
                    <thead>
                    <tr>
                        <th width="80">序号</th>
                        <th>课程名称</th>
                        <th width="120">成绩</th>
                        <th width="100">状态</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach items="${scores}" var="s" varStatus="vs">
                        <tr>
                            <td>${vs.count}</td>
                            <td>${s.courseName}</td>
                            <td style="font-weight:bold;">
                                <c:choose>
                                    <c:when test="${s.score != null}">${s.score}</c:when>
                                    <c:otherwise style="color:#999;">未录入</c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                <c:choose>
                                    <c:when test="${s.score == null}">
                                        <span style="color:#999;">-</span>
                                    </c:when>
                                    <c:when test="${s.score >= 60}">
                                        <span class="tag-pass">✅ 及格</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="tag-fail">❌ 不及格</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty scores}">
                        <tr><td colspan="4" style="text-align:center;color:#999;">暂无成绩数据, 请等待老师录入</td></tr>
                    </c:if>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>
</body>
</html>
