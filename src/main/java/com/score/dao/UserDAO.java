package com.score.dao;

import com.score.entity.User;
import com.score.util.JDBCUtil;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * 用户DAO - 负责用户相关的数据库操作
 */
public class UserDAO {

    /** 根据账号密码查询用户 (登录用) */
    public User findByLogin(String username, String password) throws SQLException {
        String sql = "SELECT u.*, c.class_name FROM t_user u " +
                     "LEFT JOIN t_class c ON u.class_id = c.id " +
                     "WHERE u.username = ? AND u.password = ?";
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        try {
            conn = JDBCUtil.getConnection();
            ps = conn.prepareStatement(sql);
            ps.setString(1, username);
            ps.setString(2, password);
            rs = ps.executeQuery();
            if (rs.next()) {
                return mapUser(rs);
            }
        } finally {
            JDBCUtil.close(conn, ps, rs);
        }
        return null;
    }

    /** 根据ID查询用户 */
    public User findById(Integer id) throws SQLException {
        String sql = "SELECT u.*, c.class_name FROM t_user u " +
                     "LEFT JOIN t_class c ON u.class_id = c.id " +
                     "WHERE u.id = ?";
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        try {
            conn = JDBCUtil.getConnection();
            ps = conn.prepareStatement(sql);
            ps.setInt(1, id);
            rs = ps.executeQuery();
            if (rs.next()) {
                return mapUser(rs);
            }
        } finally {
            JDBCUtil.close(conn, ps, rs);
        }
        return null;
    }

    /** 根据班级ID查询所有学生 */
    public List<User> findStudentsByClass(Integer classId) throws SQLException {
        String sql = "SELECT u.*, c.class_name FROM t_user u " +
                     "LEFT JOIN t_class c ON u.class_id = c.id " +
                     "WHERE u.role = 'student' AND u.class_id = ? " +
                     "ORDER BY u.username";
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        List<User> list = new ArrayList<>();
        try {
            conn = JDBCUtil.getConnection();
            ps = conn.prepareStatement(sql);
            ps.setInt(1, classId);
            rs = ps.executeQuery();
            while (rs.next()) {
                list.add(mapUser(rs));
            }
        } finally {
            JDBCUtil.close(conn, ps, rs);
        }
        return list;
    }

    /** 查询所有学生 */
    public List<User> findAllStudents() throws SQLException {
        String sql = "SELECT u.*, c.class_name FROM t_user u " +
                     "LEFT JOIN t_class c ON u.class_id = c.id " +
                     "WHERE u.role = 'student' ORDER BY u.class_id, u.username";
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        List<User> list = new ArrayList<>();
        try {
            conn = JDBCUtil.getConnection();
            ps = conn.prepareStatement(sql);
            rs = ps.executeQuery();
            while (rs.next()) {
                list.add(mapUser(rs));
            }
        } finally {
            JDBCUtil.close(conn, ps, rs);
        }
        return list;
    }

    /** ResultSet -> User */
    private User mapUser(ResultSet rs) throws SQLException {
        User u = new User();
        u.setId(rs.getInt("id"));
        u.setUsername(rs.getString("username"));
        u.setPassword(rs.getString("password"));
        u.setName(rs.getString("name"));
        u.setRole(rs.getString("role"));
        u.setClassId((Integer) rs.getObject("class_id"));
        u.setClassName(rs.getString("class_name"));
        return u;
    }
}
