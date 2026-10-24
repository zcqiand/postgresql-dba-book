# 步骤1：以 postgres 用户连接 PostgreSQL
psql -U postgres

# 步骤2：创建数据库
CREATE DATABASE techtrade;
\q

# 步骤3：重新连接并指定数据库
psql -U postgres -d techtrade

# 步骤4：执行 DDL 脚本
\i techtrade_ddl.sql

# 步骤5：验证表结构创建成功
\d techtrade.*