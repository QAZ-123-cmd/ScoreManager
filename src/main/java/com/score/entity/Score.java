package com.score.entity;

import java.io.Serializable;

/**
 * 成绩实体类
 */
public class Score implements Serializable {
    private Integer id;
    private Integer userId;       // 学生ID
    private Integer courseId;     // 课程ID
    private Double score;         // 成绩
    private Integer classId;      // 班级ID

    // 关联字段
    private String studentName;   // 学生姓名
    private String username;      // 学生学号
    private String courseName;    // 课程名称
    private String className;     // 班级名称

    public Score() {}

    public Integer getId() { return id; }
    public void setId(Integer id) { this.id = id; }

    public Integer getUserId() { return userId; }
    public void setUserId(Integer userId) { this.userId = userId; }

    public Integer getCourseId() { return courseId; }
    public void setCourseId(Integer courseId) { this.courseId = courseId; }

    public Double getScore() { return score; }
    public void setScore(Double score) { this.score = score; }

    public Integer getClassId() { return classId; }
    public void setClassId(Integer classId) { this.classId = classId; }

    public String getStudentName() { return studentName; }
    public void setStudentName(String studentName) { this.studentName = studentName; }

    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }

    public String getCourseName() { return courseName; }
    public void setCourseName(String courseName) { this.courseName = courseName; }

    public String getClassName() { return className; }
    public void setClassName(String className) { this.className = className; }

    /** 判断是否及格(>=60) */
    public boolean isPass() {
        return score != null && score >= 60;
    }
}
