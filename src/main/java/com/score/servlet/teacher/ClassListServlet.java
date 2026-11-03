package com.score.servlet.teacher;

import com.score.dao.ClazzDAO;
import com.score.entity.Clazz;
import com.score.entity.User;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

/**
 * 班级列表Servlet
 */
public class ClassListServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        // 权限检查
        HttpSession session = req.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("loginUser") : null;
        if (user == null || !"teacher".equals(user.getRole())) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        try {
            ClazzDAO clazzDAO = new ClazzDAO();
            List<Clazz> classes = clazzDAO.findAll();
            req.setAttribute("classes", classes);
            req.getRequestDispatcher("/teacher/classList.jsp").forward(req, resp);
        } catch (SQLException e) {
            e.printStackTrace();
            resp.getWriter().write("查询班级失败: " + e.getMessage());
        }
    }
}
