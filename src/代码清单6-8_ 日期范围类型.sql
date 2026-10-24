CREATE TABLE memberships (
    user_id BIGINT PRIMARY KEY,
    plan_name VARCHAR(50),
    valid_period DATERANGE
);

INSERT INTO memberships (user_id, plan_name, valid_period)
VALUES (1001, '年度会员', daterange('2026-01-01', '2026-12-31', '[]'));

-- 某日期是否在有效期内
SELECT user_id, plan_name FROM memberships WHERE valid_period @> CURRENT_DATE;