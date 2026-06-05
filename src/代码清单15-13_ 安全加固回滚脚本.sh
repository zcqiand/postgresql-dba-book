#!/bin/bash
# rollback_security.sh - 安全加固回滚脚本
# 仅在加固导致问题时使用

# 恢复原始配置
cp $PGDATA/pg_hba.conf.backup.$(date +%Y%m%d) $PGDATA/pg_hba.conf
cp $PGDATA/postgresql.conf.backup.$(date +%Y%m%d) $PGDATA/postgresql.conf

# 关闭SSL
psql -c "ALTER SYSTEM RESET ssl;"
psql -c "ALTER SYSTEM RESET ssl_cert_file;"
psql -c "ALTER SYSTEM RESET ssl_key_file;"

# 重启PostgreSQL
sudo systemctl restart postgresql

echo "安全加固已回滚，请验证连接是否恢复。"