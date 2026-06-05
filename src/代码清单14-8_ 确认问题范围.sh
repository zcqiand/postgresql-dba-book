# 1. 创建新数据目录
mkdir -p /var/lib/postgresql/18/main
chown postgres:postgres /var/lib/postgresql/18/main

# 2. 从备份恢复基准备份
pg_basebackup -h localhost -U replication -D /var/lib/postgresql/18/main -P -Xs -R

# 3. 配置恢复参数
cat > /var/lib/postgresql/18/main/postgresql.auto.conf << 'EOF'
restore_command = 'cp /var/lib/postgresql/backup/wal/%f %p'
recovery_target_time = '2026-06-04 09:45:00'
recovery_target_inclusive = off
EOF

# 4. 启动恢复
pg_ctl start -D /var/lib/postgresql/18/main