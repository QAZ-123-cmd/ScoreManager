package com.score.entity;

import java.io.Serializable;

/**
 * 课程实体类
 */
public class Course implements Serializable {
    private Integer id;
    private String courseName;
    private Double credit;

    public Course() {}

    public Integer getId() { return id; }
    public void setId(Integer id) { this.id = id; }

    public String getCourseName() { return courseName; }
    public void setCourseName(String courseName) { this.courseName = courseName; }

    public Double getCredit() { return credit; }
    public void setCredit(Double credit) { this.credit = credit; }

    @Override
    public String toString() {
        return "Course{id=" + id + ", courseName='" + courseName + "'}";
    }
}
