<%-- 教师端侧边栏 --%>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<div class="sidebar">
    <div class="logo">📚 成绩<span>管理</span></div>
    <ul class="nav">
        <li><a href="${ctx}/teacher/home" class="${param.active=='home' ? 'active' : ''}">🏠 首页</a></li>
        <li><a href="${ctx}/teacher/classes" class="${param.active=='classes' ? 'active' : ''}">🏫 班级管理</a></li>
        <li><a href="${ctx}/teacher/students" class="${param.active=='students' ? 'active' : ''}">👥 学生管理</a></li>
        <li><a href="${ctx}/teacher/scoreInput" class="${param.active=='scoreInput' ? 'active' : ''}">✏️ 成绩录入</a></li>
        <li><a href="${ctx}/teacher/statistics" class="${param.active=='statistics' ? 'active' : ''}">📊 成绩统计</a></li>
    </ul>
</div>
