-- 教学草案：非仓内迁移。先查现状再补建，不在仓内 DDL 之外重复建设
SELECT indexname, indexdef FROM pg_indexes WHERE tablename = 'oauth_code';
-- 若 code 列尚无唯一索引，补上（签发侧防重号）：
CREATE UNIQUE INDEX IF NOT EXISTS ux_oauth_code_code ON oauth_code (code);
-- 消费侧口径：DELETE 返回 1 行即拿到消费权，返回 0 行即判定已被并发消费；
-- 重放请求在库层的结局是 0 行命中，无 token 可发