-- 前置：先补装 0002 增量迁移，再插入演练账号（password 空串为受邀口径）
INSERT INTO sys_user (username, email, password, status, failed_attempts, created_at, updated_at)
VALUES ('lock_probe', 'lock_probe@example.com', '', 1, 0, now(), now());

-- 演练一：模拟连续失败 5 次（应用侧真实路径见 38-1：第 5 次失败即写锁定）
UPDATE sys_user
SET failed_attempts = 5,
    locked_until = now() + interval '15 minutes'
WHERE username = 'lock_probe';
-- 应用在跑时，此刻用 lock_probe 登录应返回 423 LOCKED（ACCOUNT_LOCKED）

-- 演练二：DBA 标准解锁口径，两列一起清，只清一列会留下中间态
UPDATE sys_user
SET failed_attempts = 0, locked_until = NULL
WHERE username = 'lock_probe';