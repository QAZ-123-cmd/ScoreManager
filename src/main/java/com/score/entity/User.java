package com.score.entity;

import java.io.Serializable;

/**
 * 用户实体类 - 教师和学生共用
 */
public class User implements Serializable {
    private Integer id;          // 主键
    private String username;     // 登录账号
    private String password;     // 密码
    private String name;         // 姓名
    private String role;         // 角色: teacher / student
    private Integer classId;     // 所属班级ID(学生才有)
    private String className;    // 班级名称(关联查询用)

    public User() {}

    public Integer getId() { return id; }
    public void setId(Integer id) { this.id = id; }

    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }

    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getRole() { return role; }
    public void setRole(String role) { this.role = role; }

    public Integer getClassId() { return classId; }
    public void setClassId(Integer classId) { this.classId = classId; }

    public String getClassName() { return className; }
    public void setClassName(String className) { this.className = className; }

    @Override
    public String toString() {
        return "User{id=" + id + ", username='" + username + "', name='" + name
                + "', role='" + role + "', classId=" + classId + "}";
    }
}
