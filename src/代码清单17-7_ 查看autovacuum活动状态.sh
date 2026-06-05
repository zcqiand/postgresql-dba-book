# 查看 orders 表的 autovacuum 统计
sudo -u postgres psql -d techtrade << 'EOF'
SELECT
    relname,
    n_live_tup AS 活元组数,
    n_dead_tup AS 死元组数,
    last_vacuum AS 上次手动VACUUM时间,
    last_autovacuum AS 上次自动VACUUM时间,
    last_autoanalyze AS 上次自动ANALYZE时间,
    vacuum_count AS VACUUM总次数,
    autovacuum_count AS 自动VACUUM次数
FROM pg_stat_user_tables
WHERE relname = 'orders';
EOF

# 检查 orders 表当前的 autovacuum 阈值设置
SELECT
    relname,
    reltuples AS 估计行数,
    reloptions AS 自定义参数
FROM pg_class
WHERE relname = 'orders';