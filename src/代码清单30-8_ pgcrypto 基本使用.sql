-- 安装扩展
CREATE EXTENSION pgcrypto;

-- 密码哈希存储（使用 bcrypt 算法）
INSERT INTO sys_user (username, password_hash)
VALUES (
    'alice',
    crypt('my_secret_password', gen_salt('bf'))
);

-- 验证密码（登录场景）
SELECT username FROM sys_user
WHERE username = 'alice'
  AND password_hash = crypt('my_secret_password', password_hash);

-- 对称加密（使用 AES）
INSERT INTO orders (order_id, encrypted_details)
VALUES (
    'ORD-2024-001',
    pgp_sym_encrypt('{"amount": 1500, "card_last4": "1234"}', 'my_aes_256_secret_key')
);

-- 解密数据
SELECT
    order_id,
    pgp_sym_decrypt(encrypted_details::bytea, 'my_aes_256_secret_key')::json AS details
FROM orders
WHERE order_id = 'ORD-2024-001';