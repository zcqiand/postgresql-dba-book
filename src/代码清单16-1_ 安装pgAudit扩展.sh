# Ubuntu 24.04 LTS 安装 pgAudit
# 注意：扩展包版本必须与 PostgreSQL 大版本匹配
sudo apt install postgresql-18-pgaudit

# 验证扩展文件是否安装成功
ls /usr/share/postgresql/18/extension/pgaudit*
# 预期输出：
# /usr/share/postgresql/18/extension/pgaudit--1.7.sql
# /usr/share/postgresql/18/extension/pgaudit.control