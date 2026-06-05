# 5. 模拟误删数据（获取当前时间）
psql -d pitr_test -c "DELETE FROM test_data WHERE id > 50;"
psql -d pitr_test -c "SELECT NOW();  -- 记录此时间作为恢复点"

# 6. 执行 PITR 恢复
# 将基准备份恢复到新目录
rm -rf /var/lib/postgresql/18/restore
pg_basebackup -h localhost -U postgres -D /var/lib/postgresql/18/restore -P -Xs -R

# 配置恢复参数
cat > /var/lib/postgresql/18/restore/postgresql.auto.conf << 'EOF'
restore_command = 'cp /var/lib/postgresql/backup/wal/%f %p'
recovery_target_time = '2026-06-04 10:35:00'
recovery_target_inclusive = off
recovery_target_action = 'promote'
EOF

touch /var/lib/postgresql/18/restore/recovery.signal

# 7. 启动恢复
pg_ctl start -D /var/lib/postgresql/18/restore

# 8. 验证数据恢复
psql -d pitr_test -p 5433 -c "SELECT COUNT(*) FROM test_data;"  # 应恢复 50 条记录