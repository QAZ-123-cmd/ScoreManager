package com.score.servlet;

import com.score.dao.UserDAO;
import com.score.entity.User;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.SQLException;

/**
 * 登录Servlet - 处理教师和学生登录
 */
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String username = req.getParameter("username");
        String password = req.getParameter("password");
        String role = req.getParameter("role"); // teacher / student

        UserDAO userDAO = new UserDAO();
        try {
            User user = userDAO.findByLogin(username, password);
            if (user == null) {
                // 账号或密码错误
                req.setAttribute("msg", "账号或密码错误!");
                req.getRequestDispatcher("/login.jsp").forward(req, resp);
                return;
            }
            // 检查角色是否匹配
            if (role != null && !role.equals(user.getRole())) {
                req.setAttribute("msg", "该账号不是" + ("teacher".equals(role) ? "教师" : "学生") + "角色!");
                req.getRequestDispatcher("/login.jsp").forward(req, resp);
                return;
            }

            // 登录成功, 存入Session
            HttpSession session = req.getSession();
            session.setAttribute("loginUser", user);

            // 根据角色跳转到首页
            if ("teacher".equals(user.getRole())) {
                resp.sendRedirect(req.getContextPath() + "/teacher/home");
            } else {
                resp.sendRedirect(req.getContextPath() + "/student/home");
            }
        } catch (SQLException e) {
            e.printStackTrace();
            req.setAttribute("msg", "数据库错误: " + e.getMessage());
            req.getRequestDispatcher("/login.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        // 直接访问 /login 时转发到登录页
        req.getRequestDispatcher("/login.jsp").forward(req, resp);
    }
}
