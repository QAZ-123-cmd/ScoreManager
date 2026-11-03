package com.score.dao;

import com.score.entity.Clazz;
import com.score.util.JDBCUtil;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * 班级DAO
 */
public class ClazzDAO {

    /** 查询所有班级 */
    public List<Clazz> findAll() throws SQLException {
        String sql = "SELECT * FROM t_class ORDER BY id";
        Connection conn = null;
        Statement stmt = null;
        ResultSet rs = null;
        List<Clazz> list = new ArrayList<>();
        try {
            conn = JDBCUtil.getConnection();
            stmt = conn.createStatement();
            rs = stmt.executeQuery(sql);
            while (rs.next()) {
                Clazz c = new Clazz();
                c.setId(rs.getInt("id"));
                c.setClassName(rs.getString("class_name"));
                list.add(c);
            }
        } finally {
            JDBCUtil.close(conn, stmt, rs);
        }
        return list;
    }

    /** 根据ID查询班级 */
    public Clazz findById(Integer id) throws SQLException {
        String sql = "SELECT * FROM t_class WHERE id = ?";
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        try {
            conn = JDBCUtil.getConnection();
            ps = conn.prepareStatement(sql);
            ps.setInt(1, id);
            rs = ps.executeQuery();
            if (rs.next()) {
                Clazz c = new Clazz();
                c.setId(rs.getInt("id"));
                c.setClassName(rs.getString("class_name"));
                return c;
            }
        } finally {
            JDBCUtil.close(conn, ps, rs);
        }
        return null;
    }
}
