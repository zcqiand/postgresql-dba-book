-- 创建电商数据库
CREATE DATABASE techtrade
  WITH
  ENCODING = 'UTF8'          -- 字符编码使用 UTF-8
  LC_COLLATE = 'zh_CN.UTF-8' -- 中文排序规则
  LC_CTYPE = 'zh_CN.UTF-8'   -- 中文字符分类
  TEMPLATE = template0;      -- 使用原始模板（允许自定义编码）

-- 切换到 techtrade 数据库
\c techtrade

-- 创建商品表：存储平台上的商品信息
CREATE TABLE products (
    id          SERIAL PRIMARY KEY,                -- 自增主键
    name        VARCHAR(200) NOT NULL,             -- 商品名称
    price       NUMERIC(10, 2) NOT NULL CHECK (price > 0),  -- 商品价格（精确到分）
    stock       INTEGER NOT NULL DEFAULT 0 CHECK (stock >= 0),  -- 库存数量
    category    VARCHAR(50) NOT NULL,              -- 商品分类
    created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP  -- 创建时间
);

-- 创建用户表：存储平台注册用户信息
CREATE TABLE users (
    id          SERIAL PRIMARY KEY,                -- 自增主键
    username    VARCHAR(50) UNIQUE NOT NULL,       -- 用户名（唯一）
    email       VARCHAR(200) UNIQUE NOT NULL,      -- 邮箱（唯一）
    role        VARCHAR(20) DEFAULT 'customer',    -- 角色：customer/vip/admin
    created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP  -- 注册时间
);