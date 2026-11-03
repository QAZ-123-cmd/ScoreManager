package com.score.servlet.teacher;

import com.score.dao.ClazzDAO;
import com.score.dao.CourseDAO;
import com.score.dao.ScoreDAO;
import com.score.entity.Clazz;
import com.score.entity.Course;
import com.score.entity.User;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * 成绩统计Servlet - 计算平均分、及格率等
 */
public class StatisticsServlet extends HttpServlet {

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

        String classIdStr = req.getParameter("classId");
        String courseIdStr = req.getParameter("courseId");

        try {
            ClazzDAO clazzDAO = new ClazzDAO();
            CourseDAO courseDAO = new CourseDAO();
            ScoreDAO scoreDAO = new ScoreDAO();

            List<Clazz> classes = clazzDAO.findAll();
            List<Course> courses = courseDAO.findAll();
            req.setAttribute("classes", classes);
            req.setAttribute("courses", courses);

            // 如果选了班级和课程, 计算统计数据
            if (classIdStr != null && courseIdStr != null
                    && !classIdStr.isEmpty() && !courseIdStr.isEmpty()) {
                Integer classId = Integer.parseInt(classIdStr);
                Integer courseId = Integer.parseInt(courseIdStr);

                // 单次统计数据
                Map<String, Object> stat = new HashMap<>();
                stat.put("avgScore", scoreDAO.avgScore(classId, courseId));
                stat.put("passRate", scoreDAO.passRate(classId, courseId));
                stat.put("maxScore", scoreDAO.maxScore(classId, courseId));
                stat.put("minScore", scoreDAO.minScore(classId, courseId));
                stat.put("totalCount", scoreDAO.totalCount(classId, courseId));
                req.setAttribute("stat", stat);
                req.setAttribute("selectedClassId", classId);
                req.setAttribute("selectedCourseId", courseId);

                Clazz clazz = clazzDAO.findById(classId);
                Course course = courseDAO.findById(courseId);
                req.setAttribute("selectedClassName", clazz != null ? clazz.getClassName() : "");
                req.setAttribute("selectedCourseName", course != null ? course.getCourseName() : "");
            }

            // 全部班级 × 全部课程的交叉统计表
            List<Map<String, Object>> allStats = new ArrayList<>();
            for (Clazz c : classes) {
                for (Course co : courses) {
                    Map<String, Object> row = new HashMap<>();
                    row.put("classId", c.getId());
                    row.put("className", c.getClassName());
                    row.put("courseId", co.getId());
                    row.put("courseName", co.getCourseName());
                    row.put("avgScore", scoreDAO.avgScore(c.getId(), co.getId()));
                    row.put("passRate", scoreDAO.passRate(c.getId(), co.getId()));
                    row.put("totalCount", scoreDAO.totalCount(c.getId(), co.getId()));
                    allStats.add(row);
                }
            }
            req.setAttribute("allStats", allStats);

            req.getRequestDispatcher("/teacher/statistics.jsp").forward(req, resp);
        } catch (SQLException e) {
            e.printStackTrace();
            resp.getWriter().write("统计失败: " + e.getMessage());
        }
    }
}
