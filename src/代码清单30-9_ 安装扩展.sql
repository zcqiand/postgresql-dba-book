-- 连接到 TechTrade 数据库
\c techtrade

-- 安装三个核心扩展
CREATE EXTENSION IF NOT EXISTS pg_stat_statements;
CREATE EXTENSION IF NOT EXISTS pg_trgm;
CREATE EXTENSION IF NOT EXISTS pgcrypto;

-- 验证扩展安装成功
SELECT extname, extversion FROM pg_extension
WHERE extname IN ('pg_stat_statements', 'pg_trgm', 'pgcrypto');

-- 查看扩展创建的所有对象
\dx pg_stat_statements
\dx pg_trgm
\dx pgcrypto