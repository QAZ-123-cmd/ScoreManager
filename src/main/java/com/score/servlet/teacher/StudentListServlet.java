package com.score.servlet.teacher;

import com.score.dao.UserDAO;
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
 * 学生列表Servlet
 */
public class StudentListServlet extends HttpServlet {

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

        // 接收筛选参数
        String classIdStr = req.getParameter("classId");
        Integer classId = null;
        if (classIdStr != null && !classIdStr.isEmpty()) {
            classId = Integer.parseInt(classIdStr);
        }

        try {
            UserDAO userDAO = new UserDAO();
            List<User> students;
            if (classId != null) {
                students = userDAO.findStudentsByClass(classId);
            } else {
                students = userDAO.findAllStudents();
            }
            req.setAttribute("students", students);
            req.setAttribute("selectedClassId", classId);
            req.getRequestDispatcher("/teacher/studentList.jsp").forward(req, resp);
        } catch (SQLException e) {
            e.printStackTrace();
            resp.getWriter().write("查询学生失败: " + e.getMessage());
        }
    }
}
