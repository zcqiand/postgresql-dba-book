# 检测业务系统备库订阅配置

# 1. 备库创建同结构表
psql -h pg-replica -U postgres -c "
CREATE DATABASE lab_mgmt_bi;
\c lab_mgmt_bi
CREATE TABLE samples (
    id SERIAL PRIMARY KEY,
    sample_code VARCHAR(64) NOT NULL,
    sample_type VARCHAR(64) NOT NULL,
    status VARCHAR(32) NOT NULL DEFAULT 'registered',
    received_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);"

# 2. 创建 SUBSCRIPTION
psql -h pg-replica -U postgres -d lab_mgmt_bi -c "
DROP SUBSCRIPTION IF EXISTS lims_samples_sub;
CREATE SUBSCRIPTION lims_samples_sub
CONNECTION 'host=pg-primary user=repl_lims password=lims_repl_pass_2026 dbname=lab_mgmt'
PUBLICATION lims_samples_pub
WITH (copy_data = true);
"

# 3. 监控复制状态
psql -h pg-replica -U postgres -d lab_mgmt_bi -c "
SELECT
    subname,
    subenabled,
    CASE
        WHEN pg_wal_lsn_diff(pg_current_wal_lsn(), received_lsn) < 1024 THEN '正常'
        WHEN pg_wal_lsn_diff(pg_current_wal_lsn(), received_lsn) < 1024*1024 THEN '轻微延迟'
        ELSE '严重延迟'
    END AS lag_status
FROM pg_stat_subscription;
"

# 4. 验证数据同步
psql -h pg-replica -d lab_mgmt_bi -c "SELECT count(*) FROM samples;"
psql -h pg-primary -d lab_mgmt -c "SELECT count(*) FROM samples;"

# 5. 测试数据变更传播
# 主库插入 → 备库验证 → 主库更新 → 备库验证 → 主库删除 → 备库验证
psql -h pg-primary -d lab_mgmt -c "
INSERT INTO samples (sample_code, sample_type, status) VALUES ('S-TEST-0001', 'water', 'registered');
"
# 等待约1秒后在备库检查
psql -h pg-replica -d lab_mgmt_bi -c "SELECT * FROM samples WHERE sample_code = 'S-TEST-0001';"