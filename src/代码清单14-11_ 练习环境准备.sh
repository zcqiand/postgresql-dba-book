# 在数据目录创建恢复配置
cat > $PGDATA/postgresql.auto.conf << 'EOF'
restore_command = 'cp /var/lib/postgresql/backup/wal/%f %p'
recovery_target_time = '2026-06-04 09:30:00'
recovery_target_inclusive = on
recovery_target_action = 'promote'
EOF

# 创建恢复信号文件
touch $PGDATA/recovery.signal