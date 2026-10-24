-- 前置：client_id/user_id/tenant_id 须引用真实存在的外键行，缺失即 23503
-- （38 章讲过的盲插老朋友），演练前先查 oauth_client 与 sys_user 各取一行；
-- 若 INSERT 仍挂 23503，先补插缺失的父行（oauth_client/sys_user/tenant）再重试
INSERT INTO oauth_code (code, client_id, user_id, tenant_id, redirect_uri, expires_at, created_at)
VALUES ('ac_probe_0001', '<真实client_id>', '<真实user_id>', '<真实tenant_id>',
        'https://lab.example.com/cb', now() + interval '5 minutes', now());
-- 演练一：第一次消费，返回 DELETE 1（示意），这 1 行就是消费权本身
DELETE FROM oauth_code WHERE code = 'ac_probe_0001';
-- 演练二：重放，返回 DELETE 0：库层视角的「code 不存在或已被使用」
DELETE FROM oauth_code WHERE code = 'ac_probe_0001';
-- 演练三：唯一约束兜底，重复签发同一 code 直接违例
INSERT INTO oauth_code (code, client_id, user_id, tenant_id, redirect_uri, expires_at, created_at)
VALUES ('ac_probe_0001', '<真实client_id>', '<真实user_id>', '<真实tenant_id>',
        'https://lab.example.com/cb', now() + interval '5 minutes', now());
-- 期望：duplicate key value violates unique constraint uk_oauth_code（示意）