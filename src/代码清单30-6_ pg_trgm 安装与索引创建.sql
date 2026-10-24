-- 安装扩展
CREATE EXTENSION pg_trgm;

-- 在成员姓名列上创建 trigram 索引
CREATE INDEX idx_member_name_trgm ON tenant_member USING gin (member_name gin_trgm_ops);