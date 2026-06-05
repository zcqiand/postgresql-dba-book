-- 创建用户年龄段表
CREATE TABLE user_age_groups (
    id BIGINT PRIMARY KEY,
    group_name VARCHAR(50),
    age_range INT4RANGE
);

-- 插入：18-35岁年龄段
INSERT INTO user_age_groups (id, group_name, age_range)
VALUES (1, '青年', int4range(18, 35));

-- 查询：找出包含30岁用户的所有年龄段
SELECT group_name
FROM user_age_groups
WHERE age_range @> 30;