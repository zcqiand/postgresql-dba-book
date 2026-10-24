-- 声明数组列
CREATE TABLE techtrade.users (
    user_id BIGINT PRIMARY KEY,
    username VARCHAR(100),
    role_names TEXT[],             -- 多个角色标签
    phone_numbers TEXT[]           -- 多个电话号码
);

-- 插入数组值
INSERT INTO techtrade.users (user_id, username, role_names)
VALUES (
    1,
    'zhangsan',
    ARRAY['admin', 'vip', 'promotion_target']
);

-- 查询：使用 ANY() 函数搜索数组元素
-- 注意：必须用 ANY()，不能用 IN
SELECT username FROM techtrade.users WHERE 'admin' = ANY(role_names);