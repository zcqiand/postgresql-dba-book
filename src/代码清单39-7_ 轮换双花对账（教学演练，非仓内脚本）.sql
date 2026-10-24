-- 演练准备（列清单按 shared 仓 0000 的 DDL）：先插一枚演练 access token，
-- 再插一枚已处轮换后状态（revoked = true）的刷新令牌，模拟延迟窗口里的旧态；
-- access_token 填 n/a 与仓内 TokenIssuer 同款（真签由 JWT 一侧持有）
WITH at AS (
  INSERT INTO oauth_access_token (token_id, access_token, client_id, expires_at, revoked)
  VALUES ('at_probe_0001', 'n/a', '<真实client_id>', now() + interval '1 hour', false)
  RETURNING id
)
INSERT INTO oauth_refresh_token (refresh_token, access_token_id, client_id, expires_at, revoked)
SELECT 'rt_probe_0001', at.id, '<真实client_id>', now() + interval '30 days', true FROM at;

-- 对账（psql 会话接下列语句；单机环境直接查，真实双中心在主从两侧各查一次，
-- 两边 revoked 值不一致的窗口就是双花窗口）：
--   SELECT refresh_token, revoked, expires_at FROM oauth_refresh_token
--   WHERE refresh_token = 'rt_probe_0001';
-- 双花模拟：手动把已轮换的旧 token 重置为未撤销态（等价于从库延迟窗口内的旧态）
UPDATE oauth_refresh_token SET revoked = false WHERE refresh_token = 'rt_probe_0001';
-- 此刻重放轮换，应用层的 revoked 检查放行，双花发生：这就是 39-3 同步升级要消灭的窗口
UPDATE oauth_refresh_token SET revoked = true WHERE refresh_token = 'rt_probe_0001';