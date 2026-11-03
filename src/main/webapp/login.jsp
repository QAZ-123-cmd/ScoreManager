<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <title>登录 - 班级学生成绩管理系统</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: "Microsoft YaHei", Arial, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .login-box {
            background: #fff;
            width: 420px;
            border-radius: 12px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.3);
            padding: 40px 35px;
        }
        .login-box h2 {
            text-align: center;
            color: #333;
            margin-bottom: 8px;
        }
        .login-box .subtitle {
            text-align: center;
            color: #888;
            font-size: 13px;
            margin-bottom: 30px;
        }
        .role-tabs {
            display: flex;
            margin-bottom: 20px;
            border-bottom: 2px solid #eee;
        }
        .role-tab {
            flex: 1;
            text-align: center;
            padding: 12px 0;
            cursor: pointer;
            color: #888;
            font-size: 15px;
            border-bottom: 3px solid transparent;
            transition: all 0.3s;
        }
        .role-tab.active {
            color: #667eea;
            border-bottom-color: #667eea;
            font-weight: bold;
        }
        .form-group {
            margin-bottom: 20px;
        }
        .form-group input {
            width: 100%;
            padding: 12px 15px;
            border: 1px solid #ddd;
            border-radius: 6px;
            font-size: 14px;
            outline: none;
            transition: border-color 0.3s;
        }
        .form-group input:focus {
            border-color: #667eea;
        }
        .btn-login {
            width: 100%;
            padding: 12px;
            background: linear-gradient(135deg, #667eea, #764ba2);
            color: #fff;
            border: none;
            border-radius: 6px;
            font-size: 16px;
            cursor: pointer;
            transition: opacity 0.3s;
        }
        .btn-login:hover { opacity: 0.9; }
        .msg {
            background: #ffeaea;
            color: #d9534f;
            padding: 10px 15px;
            border-radius: 6px;
            margin-bottom: 15px;
            font-size: 13px;
            display: ${empty msg ? 'none' : 'block'};
        }
        .tips {
            margin-top: 20px;
            padding: 12px;
            background: #f8f9ff;
            border-radius: 6px;
            font-size: 12px;
            color: #666;
            line-height: 1.8;
        }
        .tips strong { color: #667eea; }
    </style>
</head>
<body>
    <div class="login-box">
        <h2>📚 成绩管理系统</h2>
        <p class="subtitle">班级学生成绩管理平台</p>

        <div class="msg">${msg}</div>

        <form id="loginForm" action="${pageContext.request.contextPath}/login" method="post">
            <div class="role-tabs">
                <div class="role-tab active" data-role="teacher">教师登录</div>
                <div class="role-tab" data-role="student">学生登录</div>
            </div>
            <input type="hidden" name="role" id="roleInput" value="teacher">

            <div class="form-group">
                <input type="text" name="username" placeholder="请输入账号" required>
            </div>
            <div class="form-group">
                <input type="password" name="password" placeholder="请输入密码" required>
            </div>
            <button type="submit" class="btn-login">登 录</button>
        </form>

        <div class="tips">
            <strong>测试账号:</strong><br>
            教师: teacher / 123456<br>
            学生: 2021001 / 123456
        </div>
    </div>

    <script>
        // 角色切换
        document.querySelectorAll('.role-tab').forEach(tab => {
            tab.addEventListener('click', function() {
                document.querySelectorAll('.role-tab').forEach(t => t.classList.remove('active'));
                this.classList.add('active');
                document.getElementById('roleInput').value = this.dataset.role;
            });
        });
    </script>
</body>
</html>
