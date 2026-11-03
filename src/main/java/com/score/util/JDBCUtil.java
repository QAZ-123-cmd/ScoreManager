package com.score.util;

import java.io.IOException;
import java.io.InputStream;
import java.sql.*;
import java.util.Properties;

/**
 * JDBC工具类 - 封装数据库连接、关闭、增删改查公共方法
 */
public class JDBCUtil {

    private static String driver;
    private static String url;
    private static String username;
    private static String password;

    static {
        // 静态代码块, 类加载时读取配置文件
        Properties props = new Properties();
        try (InputStream is = JDBCUtil.class.getClassLoader().getResourceAsStream("db.properties")) {
            if (is == null) {
                throw new RuntimeException("找不到 db.properties 配置文件, 请确认它在 src/main/resources 下");
            }
            props.load(is);
            driver = props.getProperty("jdbc.driver");
            url = props.getProperty("jdbc.url");
            username = props.getProperty("jdbc.username");
            password = props.getProperty("jdbc.password");
            Class.forName(driver);
        } catch (IOException | ClassNotFoundException e) {
            throw new RuntimeException("JDBC配置加载失败: " + e.getMessage(), e);
        }
    }

    /** 获取数据库连接 */
    public static Connection getConnection() throws SQLException {
        return DriverManager.getConnection(url, username, password);
    }

    /** 关闭资源 */
    public static void close(Connection conn, Statement stmt, ResultSet rs) {
        try {
            if (rs != null) rs.close();
            if (stmt != null) stmt.close();
            if (conn != null) conn.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    /** 关闭资源(简化版, 无ResultSet) */
    public static void close(Connection conn, Statement stmt) {
        close(conn, stmt, null);
    }

    /**
     * 通用的增删改方法
     * @param sql  SQL语句, 使用 ? 占位符
     * @param args 占位符参数
     * @return 受影响的行数
     */
    public static int executeUpdate(String sql, Object... args) throws SQLException {
        Connection conn = null;
        PreparedStatement ps = null;
        try {
            conn = getConnection();
            ps = conn.prepareStatement(sql);
            for (int i = 0; i < args.length; i++) {
                ps.setObject(i + 1, args[i]);
            }
            return ps.executeUpdate();
        } finally {
            close(conn, ps);
        }
    }
}
