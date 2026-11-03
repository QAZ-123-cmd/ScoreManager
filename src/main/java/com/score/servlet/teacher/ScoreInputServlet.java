package com.score.servlet.teacher;

import com.score.dao.ClazzDAO;
import com.score.dao.CourseDAO;
import com.score.dao.ScoreDAO;
import com.score.dao.UserDAO;
import com.score.entity.Clazz;
import com.score.entity.Course;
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
 * 成绩录入/查询页面Servlet
 * 根据 classId 和 courseId 加载该班级该课程的所有学生成绩
 */
public class ScoreInputServlet extends HttpServlet {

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

            // 加载下拉框数据
            List<Clazz> classes = clazzDAO.findAll();
            List<Course> courses = courseDAO.findAll();
            req.setAttribute("classes", classes);
            req.setAttribute("courses", courses);

            // 如果选了班级和课程, 查询成绩
            if (classIdStr != null && courseIdStr != null
                    && !classIdStr.isEmpty() && !courseIdStr.isEmpty()) {
                Integer classId = Integer.parseInt(classIdStr);
                Integer courseId = Integer.parseInt(courseIdStr);

                List<Score> scores = scoreDAO.findByClassAndCourse(classId, courseId);
                req.setAttribute("scores", scores);
                req.setAttribute("selectedClassId", classId);
                req.setAttribute("selectedCourseId", courseId);

                Clazz clazz = clazzDAO.findById(classId);
                Course course = courseDAO.findById(courseId);
                req.setAttribute("selectedClassName", clazz != null ? clazz.getClassName() : "");
                req.setAttribute("selectedCourseName", course != null ? course.getCourseName() : "");
            }

            req.getRequestDispatcher("/teacher/scoreInput.jsp").forward(req, resp);
        } catch (SQLException e) {
            e.printStackTrace();
            resp.getWriter().write("查询失败: " + e.getMessage());
        }
    }
}
