package com.score.dao;

import com.score.entity.Score;
import com.score.util.JDBCUtil;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * 成绩DAO - 负责成绩录入、查询、统计
 */
public class ScoreDAO {

    /**
     * 查询某个班级某门课的所有学生成绩
     */
    public List<Score> findByClassAndCourse(Integer classId, Integer courseId) throws SQLException {
        String sql = "SELECT s.*, u.name AS student_name, u.username, " +
                     "c.course_name, cl.class_name " +
                     "FROM t_score s " +
                     "JOIN t_user u ON s.user_id = u.id " +
                     "JOIN t_course c ON s.course_id = c.id " +
                     "JOIN t_class cl ON s.class_id = cl.id " +
                     "WHERE s.class_id = ? AND s.course_id = ? " +
                     "ORDER BY u.username";
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        List<Score> list = new ArrayList<>();
        try {
            conn = JDBCUtil.getConnection();
            ps = conn.prepareStatement(sql);
            ps.setInt(1, classId);
            ps.setInt(2, courseId);
            rs = ps.executeQuery();
            while (rs.next()) {
                list.add(mapScore(rs));
            }
        } finally {
            JDBCUtil.close(conn, ps, rs);
        }
        return list;
    }

    /**
     * 查询某个学生的所有成绩
     */
    public List<Score> findByUserId(Integer userId) throws SQLException {
        String sql = "SELECT s.*, u.name AS student_name, u.username, " +
                     "c.course_name, cl.class_name " +
                     "FROM t_score s " +
                     "JOIN t_user u ON s.user_id = u.id " +
                     "JOIN t_course c ON s.course_id = c.id " +
                     "JOIN t_class cl ON s.class_id = cl.id " +
                     "WHERE s.user_id = ? " +
                     "ORDER BY s.course_id";
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        List<Score> list = new ArrayList<>();
        try {
            conn = JDBCUtil.getConnection();
            ps = conn.prepareStatement(sql);
            ps.setInt(1, userId);
            rs = ps.executeQuery();
            while (rs.next()) {
                list.add(mapScore(rs));
            }
        } finally {
            JDBCUtil.close(conn, ps, rs);
        }
        return list;
    }

    /**
     * 查询所有成绩(带条件)
     */
    public List<Score> findAll(Integer classId, Integer courseId) throws SQLException {
        StringBuilder sql = new StringBuilder(
            "SELECT s.*, u.name AS student_name, u.username, " +
            "c.course_name, cl.class_name " +
            "FROM t_score s " +
            "JOIN t_user u ON s.user_id = u.id " +
            "JOIN t_course c ON s.course_id = c.id " +
            "JOIN t_class cl ON s.class_id = cl.id WHERE 1=1");
        List<Object> params = new ArrayList<>();
        if (classId != null) {
            sql.append(" AND s.class_id = ?");
            params.add(classId);
        }
        if (courseId != null) {
            sql.append(" AND s.course_id = ?");
            params.add(courseId);
        }
        sql.append(" ORDER BY s.class_id, s.course_id, u.username");

        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        List<Score> list = new ArrayList<>();
        try {
            conn = JDBCUtil.getConnection();
            ps = conn.prepareStatement(sql.toString());
            for (int i = 0; i < params.size(); i++) {
                ps.setObject(i + 1, params.get(i));
            }
            rs = ps.executeQuery();
            while (rs.next()) {
                list.add(mapScore(rs));
            }
        } finally {
            JDBCUtil.close(conn, ps, rs);
        }
        return list;
    }

    /** 新增或更新成绩 (有则更新, 无则插入) */
    public void saveOrUpdate(Integer userId, Integer courseId, Integer classId, Double score) throws SQLException {
        // 先查是否已存在
        String checkSql = "SELECT id FROM t_score WHERE user_id = ? AND course_id = ?";
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        try {
            conn = JDBCUtil.getConnection();
            ps = conn.prepareStatement(checkSql);
            ps.setInt(1, userId);
            ps.setInt(2, courseId);
            rs = ps.executeQuery();
            if (rs.next()) {
                // 更新
                JDBCUtil.executeUpdate(
                    "UPDATE t_score SET score = ?, class_id = ? WHERE user_id = ? AND course_id = ?",
                    score, classId, userId, courseId);
            } else {
                // 插入
                JDBCUtil.executeUpdate(
                    "INSERT INTO t_score (user_id, course_id, score, class_id) VALUES (?, ?, ?, ?)",
                    userId, courseId, score, classId);
            }
        } finally {
            JDBCUtil.close(conn, ps, rs);
        }
    }

    /** 删除成绩 */
    public int delete(Integer id) throws SQLException {
        return JDBCUtil.executeUpdate("DELETE FROM t_score WHERE id = ?", id);
    }

    /**
     * 统计: 某班级某课程的平均分
     */
    public Double avgScore(Integer classId, Integer courseId) throws SQLException {
        String sql = "SELECT AVG(score) FROM t_score WHERE class_id = ? AND course_id = ?";
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        try {
            conn = JDBCUtil.getConnection();
            ps = conn.prepareStatement(sql);
            ps.setInt(1, classId);
            ps.setInt(2, courseId);
            rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getDouble(1);
            }
        } finally {
            JDBCUtil.close(conn, ps, rs);
        }
        return null;
    }

    /**
     * 统计: 某班级某课程的及格率 (返回百分比)
     */
    public Double passRate(Integer classId, Integer courseId) throws SQLException {
        String sql = "SELECT " +
                     "COUNT(*) AS total, " +
                     "SUM(CASE WHEN score >= 60 THEN 1 ELSE 0 END) AS pass_count " +
                     "FROM t_score WHERE class_id = ? AND course_id = ?";
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        try {
            conn = JDBCUtil.getConnection();
            ps = conn.prepareStatement(sql);
            ps.setInt(1, classId);
            ps.setInt(2, courseId);
            rs = ps.executeQuery();
            if (rs.next()) {
                int total = rs.getInt("total");
                int pass = rs.getInt("pass_count");
                if (total > 0) {
                    return (pass * 100.0) / total;
                }
            }
        } finally {
            JDBCUtil.close(conn, ps, rs);
        }
        return null;
    }

    /**
     * 统计: 某班级某课程的最高分
     */
    public Double maxScore(Integer classId, Integer courseId) throws SQLException {
        String sql = "SELECT MAX(score) FROM t_score WHERE class_id = ? AND course_id = ?";
        return singleDouble(sql, classId, courseId);
    }

    /**
     * 统计: 某班级某课程的最低分
     */
    public Double minScore(Integer classId, Integer courseId) throws SQLException {
        String sql = "SELECT MIN(score) FROM t_score WHERE class_id = ? AND course_id = ?";
        return singleDouble(sql, classId, courseId);
    }

    /**
     * 统计: 某班级某课程的总人数
     */
    public int totalCount(Integer classId, Integer courseId) throws SQLException {
        String sql = "SELECT COUNT(*) FROM t_score WHERE class_id = ? AND course_id = ?";
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        try {
            conn = JDBCUtil.getConnection();
            ps = conn.prepareStatement(sql);
            ps.setInt(1, classId);
            ps.setInt(2, courseId);
            rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getInt(1);
            }
        } finally {
            JDBCUtil.close(conn, ps, rs);
        }
        return 0;
    }

    /** 通用聚合查询 */
    private Double singleDouble(String sql, Integer classId, Integer courseId) throws SQLException {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        try {
            conn = JDBCUtil.getConnection();
            ps = conn.prepareStatement(sql);
            ps.setInt(1, classId);
            ps.setInt(2, courseId);
            rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getDouble(1);
            }
        } finally {
            JDBCUtil.close(conn, ps, rs);
        }
        return null;
    }

    /** ResultSet -> Score */
    private Score mapScore(ResultSet rs) throws SQLException {
        Score s = new Score();
        s.setId(rs.getInt("id"));
        s.setUserId(rs.getInt("user_id"));
        s.setCourseId(rs.getInt("course_id"));
        s.setScore(rs.getDouble("score"));
        s.setClassId(rs.getInt("class_id"));
        s.setStudentName(rs.getString("student_name"));
        s.setUsername(rs.getString("username"));
        s.setCourseName(rs.getString("course_name"));
        s.setClassName(rs.getString("class_name"));
        return s;
    }
}
