-- pg_stat_statements：检查查询统计
SELECT
    substr(query, 1, 60) AS query_preview,
    calls,
    mean_exec_time::numeric(10,2) AS avg_ms
FROM pg_stat_statements
ORDER BY calls DESC
LIMIT 5;

-- pg_trgm：测试模糊搜索
SELECT member_name, similarity(member_name, '张') AS sim
FROM tenant_member
WHERE member_name % '张'
ORDER BY sim DESC
LIMIT 10;

-- pgcrypto：验证加密/解密
SELECT
    id,
    username,
    decrypt_user_sensitive(id).id_card AS decrypted_id_card
FROM sys_user
WHERE id_card_encrypted IS NOT NULL
LIMIT 3;