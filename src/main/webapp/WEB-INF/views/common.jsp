<%-- 公共样式片段 --%>
<%-- 使用方式: <%@ include file="/WEB-INF/views/common.jsp" %> --%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<style>
    * { margin: 0; padding: 0; box-sizing: border-box; }
    body {
        font-family: "Microsoft YaHei", Arial, sans-serif;
        background: #f0f2f5;
        min-height: 100vh;
    }
    .layout { display: flex; min-height: 100vh; }

    /* 侧边栏 */
    .sidebar {
        width: 220px;
        background: #001529;
        color: #fff;
        flex-shrink: 0;
    }
    .sidebar .logo {
        padding: 20px;
        font-size: 16px;
        font-weight: bold;
        text-align: center;
        border-bottom: 1px solid #1f2f3f;
    }
    .sidebar .logo span { color: #667eea; }
    .sidebar .nav { list-style: none; padding: 10px 0; }
    .sidebar .nav li a {
        display: block;
        padding: 14px 25px;
        color: #b0bec5;
        text-decoration: none;
        font-size: 14px;
        transition: all 0.3s;
        border-left: 3px solid transparent;
    }
    .sidebar .nav li a:hover {
        background: #1f2f3f;
        color: #fff;
    }
    .sidebar .nav li a.active {
        background: #667eea;
        color: #fff;
        border-left-color: #fff;
    }

    /* 主内容区 */
    .main { flex: 1; display: flex; flex-direction: column; }
    .topbar {
        height: 60px;
        background: #fff;
        display: flex;
        align-items: center;
        justify-content: space-between;
        padding: 0 25px;
        box-shadow: 0 1px 4px rgba(0,0,0,0.1);
    }
    .topbar .welcome { font-size: 14px; color: #333; }
    .topbar .welcome strong { color: #667eea; margin: 0 5px; }
    .topbar .logout {
        color: #e74c3c;
        text-decoration: none;
        font-size: 14px;
        padding: 6px 15px;
        border: 1px solid #e74c3c;
        border-radius: 4px;
        transition: all 0.3s;
    }
    .topbar .logout:hover { background: #e74c3c; color: #fff; }

    .content { padding: 25px; flex: 1; }
    .page-title {
        font-size: 20px;
        color: #333;
        margin-bottom: 20px;
        padding-bottom: 10px;
        border-bottom: 2px solid #667eea;
        display: inline-block;
    }

    /* 卡片 */
    .card {
        background: #fff;
        border-radius: 8px;
        box-shadow: 0 2px 12px rgba(0,0,0,0.08);
        padding: 20px;
        margin-bottom: 20px;
    }

    /* 表格 */
    table {
        width: 100%;
        border-collapse: collapse;
        font-size: 14px;
    }
    table th {
        background: #f5f7fa;
        padding: 12px 10px;
        text-align: left;
        color: #333;
        font-weight: 600;
        border-bottom: 2px solid #e4e7ed;
    }
    table td {
        padding: 12px 10px;
        border-bottom: 1px solid #ebeef5;
        color: #606266;
    }
    table tr:hover td { background: #f5f7fa; }

    /* 按钮 */
    .btn {
        padding: 8px 18px;
        border: none;
        border-radius: 4px;
        cursor: pointer;
        font-size: 14px;
        text-decoration: none;
        display: inline-block;
        transition: all 0.3s;
    }
    .btn-primary { background: #667eea; color: #fff; }
    .btn-primary:hover { background: #5a6fd6; }
    .btn-success { background: #27ae60; color: #fff; }
    .btn-success:hover { background: #229954; }
    .btn-warning { background: #f39c12; color: #fff; }
    .btn-warning:hover { background: #d68910; }
    .btn-danger { background: #e74c3c; color: #fff; }
    .btn-danger:hover { background: #c0392b; }

    /* 表单 */
    .form-inline {
        display: flex;
        gap: 15px;
        align-items: center;
        margin-bottom: 20px;
        flex-wrap: wrap;
    }
    .form-inline select, .form-inline input {
        padding: 8px 12px;
        border: 1px solid #dcdfe6;
        border-radius: 4px;
        font-size: 14px;
        outline: none;
    }
    .form-inline select:focus, .form-inline input:focus {
        border-color: #667eea;
    }

    /* 统计卡片 */
    .stat-grid {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
        gap: 20px;
        margin-bottom: 25px;
    }
    .stat-item {
        background: #fff;
        border-radius: 8px;
        padding: 20px;
        text-align: center;
        box-shadow: 0 2px 12px rgba(0,0,0,0.08);
    }
    .stat-item .stat-num {
        font-size: 28px;
        font-weight: bold;
        color: #667eea;
        margin-bottom: 8px;
    }
    .stat-item .stat-label {
        font-size: 13px;
        color: #888;
    }

    /* 状态标签 */
    .tag-pass {
        color: #27ae60;
        font-weight: bold;
    }
    .tag-fail {
        color: #e74c3c;
        font-weight: bold;
    }

    /* 消息提示 */
    .alert {
        padding: 12px 20px;
        border-radius: 6px;
        margin-bottom: 15px;
        font-size: 14px;
    }
    .alert-success { background: #e8f8f0; color: #27ae60; border: 1px solid #a3d9b1; }
    .alert-info { background: #e8f0fe; color: #667eea; border: 1px solid #b3c7f7; }

    .score-input {
        width: 80px;
        padding: 6px 8px;
        border: 1px solid #dcdfe6;
        border-radius: 4px;
        text-align: center;
        font-size: 14px;
    }
    .score-input:focus { border-color: #667eea; outline: none; }

    /* 首页菜单卡片 */
    .menu-grid {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
        gap: 20px;
    }
    .menu-card {
        background: #fff;
        border-radius: 8px;
        padding: 30px 20px;
        text-align: center;
        box-shadow: 0 2px 12px rgba(0,0,0,0.08);
        text-decoration: none;
        color: inherit;
        transition: all 0.3s;
    }
    .menu-card:hover {
        transform: translateY(-5px);
        box-shadow: 0 8px 20px rgba(102,126,234,0.3);
    }
    .menu-card .icon {
        font-size: 40px;
        margin-bottom: 12px;
    }
    .menu-card .title {
        font-size: 16px;
        color: #333;
        font-weight: 600;
        margin-bottom: 6px;
    }
    .menu-card .desc {
        font-size: 12px;
        color: #888;
    }
</style>
