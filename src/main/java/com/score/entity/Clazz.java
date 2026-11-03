package com.score.entity;

import java.io.Serializable;

/**
 * 班级实体类
 */
public class Clazz implements Serializable {
    private Integer id;
    private String className;

    public Clazz() {}

    public Integer getId() { return id; }
    public void setId(Integer id) { this.id = id; }

    public String getClassName() { return className; }
    public void setClassName(String className) { this.className = className; }

    @Override
    public String toString() {
        return "Clazz{id=" + id + ", className='" + className + "'}";
    }
}
