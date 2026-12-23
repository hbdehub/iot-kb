-- 创建数据库
CREATE DATABASE IF NOT EXISTS iot_kb
    DEFAULT CHARACTER SET utf8mb4
    DEFAULT COLLATE utf8mb4_unicode_ci;

USE iot_kb;

-- 用户表
CREATE TABLE users (
    id         BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '用户ID',
    username   VARCHAR(50)     NOT NULL COMMENT '用户名',
    password   VARCHAR(100)    NOT NULL COMMENT '密码（BCrypt 哈希）',
    email      VARCHAR(100)    NOT NULL COMMENT '邮箱',
    created_at DATETIME        NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_at DATETIME        NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    is_deleted TINYINT(1)      NOT NULL DEFAULT 0 COMMENT '是否删除：0否 1是',
    PRIMARY KEY (id),
    UNIQUE KEY uk_users_username (username)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4
  COLLATE = utf8mb4_unicode_ci
  COMMENT = '用户表';