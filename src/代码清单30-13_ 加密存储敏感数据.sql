-- 添加加密字段
-- 教学演示：假设已通过应用迁移为 sys_user 增加 id_card/phone 明文列
ALTER TABLE sys_user
ADD COLUMN id_card_encrypted bytea,
ADD COLUMN phone_encrypted bytea;

-- 加密现有数据（生产环境应从密钥管理服务获取密钥）
SET app.encryption_key = 'identity_secret_key_v1_2026';

UPDATE sys_user
SET id_card_encrypted = pgp_sym_encrypt(id_card, 'identity_secret_key_v1_2026')
WHERE id_card IS NOT NULL;

-- 创建解密函数
CREATE OR REPLACE FUNCTION decrypt_user_sensitive(user_id_param bigint)
RETURNS TABLE (id_card text, phone text) AS $$
BEGIN
    RETURN QUERY
    SELECT
        pgp_sym_decrypt(u.id_card_encrypted, 'identity_secret_key_v1_2026')::text,
        pgp_sym_decrypt(u.phone_encrypted, 'identity_secret_key_v1_2026')::text
    FROM sys_user u
    WHERE u.id = user_id_param;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;