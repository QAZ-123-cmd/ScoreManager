package com.score.servlet.student;

import com.score.dao.ScoreDAO;
import com.score.entity.Score;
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
 * 学生查询自己成绩Servlet
 */
public class MyScoreServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        // 权限检查
        HttpSession session = req.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("loginUser") : null;
        if (user == null || !"student".equals(user.getRole())) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        try {
            ScoreDAO scoreDAO = new ScoreDAO();
            List<Score> scores = scoreDAO.findByUserId(user.getId());
            req.setAttribute("scores", scores);
            req.getRequestDispatcher("/student/myScore.jsp").forward(req, resp);
        } catch (SQLException e) {
            e.printStackTrace();
            resp.getWriter().write("查询成绩失败: " + e.getMessage());
        }
    }
}
