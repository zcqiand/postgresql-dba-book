-- 连接 PgBouncer（通过任意节点）
psql -h 192.168.1.103 -p 6432 -U postgres fintech

-- 创建测试表
CREATE TABLE accounts (
    id SERIAL PRIMARY KEY,
    account_no VARCHAR(20) NOT NULL UNIQUE,
    balance DECIMAL(15,2) NOT NULL DEFAULT 0,
    updated_at TIMESTAMP DEFAULT NOW()
);

-- 插入初始数据
INSERT INTO accounts (account_no, balance) VALUES
    ('ACC001', 10000.00),
    ('ACC002', 50000.00);

-- 验证数据
SELECT * FROM accounts;

-- 确认主从状态
SELECT pg_is_in_recovery();