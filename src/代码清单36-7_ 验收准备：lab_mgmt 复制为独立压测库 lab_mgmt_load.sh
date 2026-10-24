# 压测绝不直接打生产主库：用 lab_mgmt 的完整副本 lab_mgmt_load 当靶场。
# 小库用管道直灌即可；数据量大（数 GB 以上）时改用归档格式，可并行恢复且能中断续传：
#   pg_dump -Fc -d lab_mgmt -f lab_mgmt.dump
#   pg_restore -d lab_mgmt_load lab_mgmt.dump
$ createdb lab_mgmt_load
$ pg_dump lab_mgmt | psql -q lab_mgmt_load
# 守卫：父行的 contract_id 要挂到 contracts 已有行上；只做过第 33 章 DDL 的库
# contracts 是空的，min(id) 会取到 NULL，整批 INSERT 挂在 FK 上且报错不指向真因。
# 计数为 0 的读者，先从 lab_mgmt 抽一行真实合同插入副本，再回来继续
$ psql -d lab_mgmt_load -c "SELECT count(*) AS contracts FROM contracts;"
# 预置压测父行：samples.receipt_id 外键指向 sample_receipts(id)，
# 36-6 脚本里的 R- 单号全靠这里兜底；不预置，写事务会全数挂在 FK violation 上。
# 下面 10 列是 sample_receipts 全部 NOT NULL 且无默认值的列，一个不能少：
# flow_history/created_at/updated_at 带 DEFAULT 可省；flow_status 按 ch35
# 口径填小写 wire 值 receiving；commission_code 租户内唯一，按序号互异生成
$ psql -d lab_mgmt_load << 'EOF'
INSERT INTO sample_receipts (id, tenant_id, commission_date, contract_id, commission_code,
                             category_code, received_by, sample_source, test_category, flow_status)
SELECT 'R-' || lpad(g::text, 6, '0'),
       'tenant_demo',
       '2026-09-15',
       (SELECT min(id) FROM contracts),
       'WT-' || lpad(g::text, 6, '0'),
       'RN-BNZH',
       'loadtest',
       '送检',
       '常规检测',
       'receiving'
FROM generate_series(1, 9999) AS g
ON CONFLICT (id) DO NOTHING;
EOF
# 关闭压测库 autovacuum：压测要的是可复现的稳定口径，
# autovacuum 在压测中途启动会抢 IO/CPU，把 TPS 曲线搅成锯齿、让两轮结果不可比
$ psql -d postgres -c "ALTER DATABASE lab_mgmt_load SET autovacuum = off;"
# ALTER DATABASE 的设置只对新建连接生效，重连一次再确认
$ psql -d lab_mgmt_load -c "SHOW autovacuum;"