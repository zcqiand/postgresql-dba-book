# Ubuntu 24.04 环境
sudo apt-get update
sudo apt-get install -y postgresql-18-pgaudit

# 创建审计日志表空间（隔离于主数据盘）
sudo -u postgres mkdir -p /pgAudit/lundb
sudo -u postgres chown postgres:postgres /pgAudit/lundb

# 在数据库中创建审计表空间
psql -U postgres -d tradb <<'EOF'
CREATE TABLESPACE audit_ts LOCATION '/pgAudit/lundb';
EOF