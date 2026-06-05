-- 用户画像表：用 JSONB 存储用户标签
CREATE TABLE user_profiles (
    user_id BIGINT PRIMARY KEY,
    username VARCHAR(100),
    -- 固定字段
    registration_date TIMESTAMP,
    -- 动态标签：用 JSONB 数组存储
    behavior_tags JSONB DEFAULT '[]'::JSONB
);

-- 插入用户标签
INSERT INTO user_profiles (user_id, username, behavior_tags)
VALUES (
    1,
    '张三',
    '["电子产品爱好者", "价格敏感型", "深夜购物者", "复购率高"]'::JSONB
);