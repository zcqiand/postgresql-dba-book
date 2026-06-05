# 1. 确认 WAL 归档存在且连续
ls /var/lib/postgresql/backup/wal/ | head -20

# 2. 设置精确恢复时间点
cat > $PGDATA/postgresql.auto.conf << 'EOF'
restore_command = 'cp /var/lib/postgresql/backup/wal/%f %p'
recovery_target_time = '2026-06-04 09:45:00'
recovery_target_inclusive = off
recovery_target_action = 'promote'
EOF

# 3. 创建恢复信号并重启
touch $PGDATA/recovery.signal
pg_ctl restart -D $PGDATA

# 4. 验证数据恢复
psql -c "SELECT COUNT(*) FROM orders;"