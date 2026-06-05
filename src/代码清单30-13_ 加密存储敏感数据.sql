-- 添加加密字段
ALTER TABLE users
ADD COLUMN id_card_encrypted bytea,
ADD COLUMN bank_card_encrypted bytea;

-- 加密现有数据（生产环境应从密钥管理服务获取密钥）
SET app.encryption_key = 'techtrade_secret_key_v1_2024';

UPDATE users
SET id_card_encrypted = pgp_sym_encrypt(id_card, 'techtrade_secret_key_v1_2024')
WHERE id_card IS NOT NULL;

-- 创建解密函数
CREATE OR REPLACE FUNCTION decrypt_user_sensitive(user_id_param bigint)
RETURNS TABLE (id_card text, bank_card text) AS $$
BEGIN
    RETURN QUERY
    SELECT
        pgp_sym_decrypt(u.id_card_encrypted, 'techtrade_secret_key_v1_2024')::text,
        pgp_sym_decrypt(u.bank_card_encrypted, 'techtrade_secret_key_v1_2024')::text
    FROM users u
    WHERE u.id = user_id_param;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;