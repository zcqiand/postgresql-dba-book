-- 查看当前数据库已安装的所有扩展
SELECT * FROM pg_extension ORDER BY extname;

-- 安装扩展（数据库级别，每个数据库需要单独安装）
CREATE EXTENSION IF NOT EXISTS pg_stat_statements;
CREATE EXTENSION IF NOT EXISTS pg_trgm;
CREATE EXTENSION IF NOT EXISTS pgcrypto;

-- 更新扩展到新版本
ALTER EXTENSION pg_stat_statements UPDATE TO '1.8';

-- 卸载扩展（会删除扩展创建的所有对象，谨慎操作！）
DROP EXTENSION pg_stat_statements CASCADE;