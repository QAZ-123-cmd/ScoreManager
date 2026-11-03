<%-- 学生端侧边栏 --%>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<div class="sidebar">
    <div class="logo">📚 成绩<span>管理</span></div>
    <ul class="nav">
        <li><a href="${ctx}/student/home" class="${param.active=='home' ? 'active' : ''}">🏠 首页</a></li>
        <li><a href="${ctx}/student/myScore" class="${param.active=='myScore' ? 'active' : ''}">📖 我的成绩</a></li>
    </ul>
</div>
