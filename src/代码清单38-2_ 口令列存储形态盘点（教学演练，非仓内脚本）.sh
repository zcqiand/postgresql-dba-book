$ psql -d identity_saas
-- 看存储形态，不取明文：BCrypt 哈希 60 字符定长、$2 开头（$2a$/$2b$ 等）；
-- dev 种子为 plain: 前缀占位（见 38-1 注释），空串是受邀未激活的用户
SELECT username, status,
       left(password, 4) AS password_head,
       length(password)  AS pwd_len
FROM sys_user
ORDER BY created_at DESC
LIMIT 5;