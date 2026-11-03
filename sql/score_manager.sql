-- =====================================================
-- 班级学生成绩管理系统 数据库脚本
-- 数据库: score_manager
-- =====================================================

-- 创建数据库
CREATE DATABASE IF NOT EXISTS score_manager
    DEFAULT CHARACTER SET utf8mb4
    DEFAULT COLLATE utf8mb4_unicode_ci;

USE score_manager;

-- -----------------------------------------------------
-- 1. 用户表 (教师和学生共用, 通过role区分)
-- -----------------------------------------------------
DROP TABLE IF EXISTS t_user;
CREATE TABLE t_user (
    id          INT PRIMARY KEY AUTO_INCREMENT COMMENT '主键',
    username    VARCHAR(50) NOT NULL UNIQUE COMMENT '登录账号',
    password    VARCHAR(50) NOT NULL COMMENT '密码',
    name        VARCHAR(50) NOT NULL COMMENT '姓名',
    role        VARCHAR(20) NOT NULL COMMENT '角色: teacher / student',
    class_id    INT DEFAULT NULL COMMENT '所属班级ID(学生才有)',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户表';

-- -----------------------------------------------------
-- 2. 班级表
-- -----------------------------------------------------
DROP TABLE IF EXISTS t_class;
CREATE TABLE t_class (
    id          INT PRIMARY KEY AUTO_INCREMENT COMMENT '主键',
    class_name  VARCHAR(50) NOT NULL COMMENT '班级名称',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='班级表';

-- -----------------------------------------------------
-- 3. 课程表
-- -----------------------------------------------------
DROP TABLE IF EXISTS t_course;
CREATE TABLE t_course (
    id          INT PRIMARY KEY AUTO_INCREMENT COMMENT '主键',
    course_name VARCHAR(50) NOT NULL COMMENT '课程名称',
    credit      DECIMAL(3,1) DEFAULT 0 COMMENT '学分',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='课程表';

-- -----------------------------------------------------
-- 4. 成绩表
-- -----------------------------------------------------
DROP TABLE IF EXISTS t_score;
CREATE TABLE t_score (
    id          INT PRIMARY KEY AUTO_INCREMENT COMMENT '主键',
    user_id     INT NOT NULL COMMENT '学生ID',
    course_id   INT NOT NULL COMMENT '课程ID',
    score       DECIMAL(5,2) NOT NULL COMMENT '成绩(0-100)',
    class_id    INT NOT NULL COMMENT '班级ID',
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    UNIQUE KEY uk_user_course (user_id, course_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='成绩表';

-- =====================================================
-- 初始化测试数据
-- =====================================================

-- 班级 (3个班)
INSERT INTO t_class (class_name) VALUES
('计科2101班'),
('计科2102班'),
('软工2101班');

-- 课程 (4门)
INSERT INTO t_course (course_name, credit) VALUES
('高等数学', 4.0),
('Java程序设计', 3.0),
('数据库原理', 3.0),
('英语', 2.0);

-- 教师账号 (账号: teacher / 密码: 123456)
INSERT INTO t_user (username, password, name, role) VALUES
('teacher', '123456', '张老师', 'teacher'),
('teacher2', '123456', '李老师', 'teacher');

-- 学生账号 (密码都是 123456)
INSERT INTO t_user (username, password, name, role, class_id) VALUES
-- 计科2101班 (5人)
('2021001', '123456', '张三', 'student', 1),
('2021002', '123456', '李四', 'student', 1),
('2021003', '123456', '王五', 'student', 1),
('2021004', '123456', '赵六', 'student', 1),
('2021005', '123456', '钱七', 'student', 1),
-- 计科2102班 (5人)
('2021101', '123456', '孙八', 'student', 2),
('2021102', '123456', '周九', 'student', 2),
('2021103', '123456', '吴十', 'student', 2),
('2021104', '123456', '郑十一', 'student', 2),
('2021105', '123456', '冯十二', 'student', 2),
-- 软工2101班 (5人)
('2021201', '123456', '陈一', 'student', 3),
('2021202', '123456', '褚二', 'student', 3),
('2021203', '123456', '卫三', 'student', 3),
('2021204', '123456', '蒋四', 'student', 3),
('2021205', '123456', '沈五', 'student', 3);

-- 成绩数据 (随机生成一些成绩, 便于测试)
INSERT INTO t_score (user_id, course_id, score, class_id) VALUES
-- 计科2101班 (user_id 6-10)
(6, 1, 85.5, 1), (6, 2, 92.0, 1), (6, 3, 78.5, 1), (6, 4, 88.0, 1),
(7, 1, 76.0, 1), (7, 2, 81.5, 1), (7, 3, 65.0, 1), (7, 4, 79.0, 1),
(8, 1, 95.0, 1), (8, 2, 88.5, 1), (8, 3, 91.0, 1), (8, 4, 93.5, 1),
(9, 1, 58.0, 1), (9, 2, 62.5, 1), (9, 3, 55.0, 1), (9, 4, 70.0, 1),
(10, 1, 72.5, 1), (10, 2, 80.0, 1), (10, 3, 85.5, 1), (10, 4, 68.0, 1),
-- 计科2102班 (user_id 11-15)
(11, 1, 88.0, 2), (11, 2, 75.5, 2), (11, 3, 82.0, 2), (11, 4, 90.0, 2),
(12, 1, 45.0, 2), (12, 2, 52.5, 2), (12, 3, 48.0, 2), (12, 4, 55.0, 2),
(13, 1, 91.5, 2), (13, 2, 95.0, 2), (13, 3, 89.0, 2), (13, 4, 87.5, 2),
(14, 1, 66.0, 2), (14, 2, 70.5, 2), (14, 3, 73.0, 2), (14, 4, 68.5, 2),
(15, 1, 82.0, 2), (15, 2, 78.5, 2), (15, 3, 85.0, 2), (15, 4, 80.0, 2);

-- 查询验证
SELECT '班级列表' AS info;
SELECT * FROM t_class;
SELECT '课程列表' AS info;
SELECT * FROM t_course;
SELECT '用户列表' AS info;
SELECT id, username, name, role, class_id FROM t_user;
