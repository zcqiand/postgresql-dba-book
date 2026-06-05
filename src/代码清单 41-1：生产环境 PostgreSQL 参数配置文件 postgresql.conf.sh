
# =============================================
# 生产环境 PostgreSQL 18 参数配置基线
# 文件位置：/etc/postgresql/18/main/postgresql.conf
# =============================================

# --- 连接配置 ---
max_connections = 300                # 最大连接数，根据预估并发设置
superuser_reserved_connections = 10   # 保留给超级用户的连接

# --- 内存配置（关键！）---
# shared_buffers：建议设置为物理内存的 25%-40%
# 注意：PostgreSQL 会同时使用系统页缓存，不需要设太大
shared_buffers = 8GB                  # 假设服务器有 32GB 内存
effective_cache_size = 24GB          # 操作系统 + PostgreSQL 可用的总缓存
work_mem = 64MB                       # 单个查询操作符的内存上限
maintenance_work_mem = 2GB            # 维护操作专用内存（VACUUM/INDEX）
temp_buffers = 16MB                   # 临时表操作内存

# --- WAL 配置 ---
wal_level = replica                  # 开启逻辑复制和 WAL 归档
max_wal_senders = 10                  # 最大复制连接数
max_replication_slots = 10            # 复制槽数量
wal_buffers = 64MB                    # WAL 写入缓冲
wal_writer_delay = 200ms              # WAL 写入频率

# --- 写入优化 ---
# 适度增加 WAL 文件大小，减少 checkpoint 频率
min_wal_size = 1GB
max_wal_size = 4GB
checkpoint_timeout = 15min
checkpoint_completion_target = 0.9   # 控制检查点完成速度

# --- 查询规划器 ---
random_page_cost = 1.1               # SSD 存储设为 1.1，HDD 设为 4.0
effective_io_concurrency = 200       # SSD 设为 200，HDD 设为 1
default_statistics_target = 200      # 统计信息采样量

# --- 日志与慢查询 ---
log_destination = 'csvlog'           # CSV 格式日志，便于分析
logging_collector = on               # 开启日志收集
log_directory = 'log'                # 日志目录
log_filename = 'postgresql-%Y-%m-%d_%H%M%S.log'
log_rotation_age = 1d                # 每天轮转
log_rotation_size = 100MB            # 每 100MB 轮转
log_min_duration_statement = 1000    # 记录超过 1 秒的查询
log_connections = on                 # 记录连接
log_disconnections = on               # 记录断开连接
log_lock_waits = on                  # 记录锁等待（超过 1 秒）
log_temp_files = 0                   # 记录临时文件使用

# --- 复制配置 ---
synchronous_commit = on              # 同步提交（金融场景建议开启）
synchronous_standby_names = '*'      # 同步备库列表

# --- 归档配置 ---
archive_mode = on
archive_command = 'test ! -f /mnt/server/archivedir/%f && cp %p /mnt/server/archivedir/%f'
archive_timeout = 300                # 强制归档超时（5 分钟）

# --- 资源限制 ---
max_worker_processes = 16            # 根据 CPU 核心数设置
max_parallel_workers_per_gather = 4  # 并行查询 worker 数
max_parallel_workers = 16            # 总并行 worker 数
max_parallel_maintenance_workers = 4 # 维护操作的并行 worker 数