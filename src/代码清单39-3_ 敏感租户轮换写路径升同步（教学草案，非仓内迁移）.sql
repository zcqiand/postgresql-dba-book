-- 教学草案：非仓内迁移。默认签发池沿用 37-3 的 token_writer（off），敏感租户新开同步池
CREATE ROLE token_writer_sync LOGIN PASSWORD '<强口令>';
ALTER ROLE token_writer_sync SET synchronous_commit = on;
-- 生效机制与 37-3 的 ALTER ROLE 同款：对新登录会话生效；
-- 轮换连接池按租户分级路由：敏感租户用 token_writer_sync，其余沿用 token_writer
-- 代价：每次轮换多等一个 DC 间往返（毫秒级，示意），换零双花窗口