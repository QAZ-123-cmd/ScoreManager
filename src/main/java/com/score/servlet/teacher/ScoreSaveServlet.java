package com.score.servlet.teacher;

import com.score.dao.ScoreDAO;
import com.score.entity.User;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.SQLException;
import java.util.Map;

/**
 * 保存成绩Servlet
 * 处理批量提交的成绩数据
 */
public class ScoreSaveServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        // 权限检查
        HttpSession session = req.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("loginUser") : null;
        if (user == null || !"teacher".equals(user.getRole())) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        String classIdStr = req.getParameter("classId");
        String courseIdStr = req.getParameter("courseId");

        if (classIdStr == null || courseIdStr == null) {
            resp.getWriter().write("参数错误");
            return;
        }

        Integer classId = Integer.parseInt(classIdStr);
        Integer courseId = Integer.parseInt(courseIdStr);

        try {
            ScoreDAO scoreDAO = new ScoreDAO();

            // 获取所有参数, 格式: score_userId = "85"
            Map<String, String[]> paramMap = req.getParameterMap();
            int count = 0;
            for (Map.Entry<String, String[]> entry : paramMap.entrySet()) {
                String key = entry.getKey();
                if (key.startsWith("score_")) {
                    String userIdStr = key.substring("score_".length());
                    String scoreStr = entry.getValue()[0];
                    if (!scoreStr.isEmpty()) {
                        Integer userId = Integer.parseInt(userIdStr);
                        Double score = Double.parseDouble(scoreStr);
                        scoreDAO.saveOrUpdate(userId, courseId, classId, score);
                        count++;
                    }
                }
            }

            // 保存成功, 重定向回录入页面
            resp.sendRedirect(req.getContextPath()
                    + "/teacher/scoreInput?classId=" + classId + "&courseId=" + courseId
                    + "&msg=保存成功,共保存" + count + "条成绩");
        } catch (SQLException | NumberFormatException e) {
            e.printStackTrace();
            resp.getWriter().write("保存失败: " + e.getMessage());
        }
    }
}
