package com.score.dao;

import com.score.entity.Course;
import com.score.util.JDBCUtil;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * 课程DAO
 */
public class CourseDAO {

    /** 查询所有课程 */
    public List<Course> findAll() throws SQLException {
        String sql = "SELECT * FROM t_course ORDER BY id";
        Connection conn = null;
        Statement stmt = null;
        ResultSet rs = null;
        List<Course> list = new ArrayList<>();
        try {
            conn = JDBCUtil.getConnection();
            stmt = conn.createStatement();
            rs = stmt.executeQuery(sql);
            while (rs.next()) {
                Course c = new Course();
                c.setId(rs.getInt("id"));
                c.setCourseName(rs.getString("course_name"));
                c.setCredit(rs.getDouble("credit"));
                list.add(c);
            }
        } finally {
            JDBCUtil.close(conn, stmt, rs);
        }
        return list;
    }

    /** 根据ID查询课程 */
    public Course findById(Integer id) throws SQLException {
        String sql = "SELECT * FROM t_course WHERE id = ?";
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        try {
            conn = JDBCUtil.getConnection();
            ps = conn.prepareStatement(sql);
            ps.setInt(1, id);
            rs = ps.executeQuery();
            if (rs.next()) {
                Course c = new Course();
                c.setId(rs.getInt("id"));
                c.setCourseName(rs.getString("course_name"));
                c.setCredit(rs.getDouble("credit"));
                return c;
            }
        } finally {
            JDBCUtil.close(conn, ps, rs);
        }
        return null;
    }
}
