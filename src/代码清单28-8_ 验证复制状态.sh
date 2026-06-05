# 检查订阅是否正常运行
psql -h pg-replica -U postgres -d techtrade_bi -c "
SELECT 
    subname,
    subenabled::text,
    subconninfo,
    CASE 
        WHEN pg_wal_lsn_diff(pg_current_wal_lsn(), received_lsn) < 1024 THEN '正常'
        WHEN pg_wal_lsn_diff(pg_current_wal_lsn(), received_lsn) < 1024*1024 THEN '轻微延迟'
        ELSE '严重延迟'
    END AS lag_status
FROM pg_stat_subscription;
"

# 期望输出示例：
#    subname     | subenabled | lag_status
# ---------------+------------+------------
#  techtrade_products_sub | true       | 正常