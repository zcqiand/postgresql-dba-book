-- 查看当前 work_mem
SHOW work_mem;

-- 查看当前连接数和最大连接数
SHOW max_connections;
SELECT count(*) FROM pg_stat_activity;

-- 估算 OLTP 系统 work_mem 总消耗
-- 假设：max_connections=200, work_mem=64MB, 峰值并发 50 连接
-- 50 × 64MB = 3.2GB（可接受）


> **注意**：work_mem 是 per-connection × per-operator，不是 per-query。如果一个查询有多个排序操作符，可能消耗多倍 work_mem。设置时要考虑查询复杂度。 <!-- error-alert-03 -->

**MySQL 对比**：MySQL 没有 work_mem 的等效参数，其排序内存由 sort_buffer_size 控制，但这是会话级设置且不会动态调整。PG 的 work_mem 更精细，可以针对不同操作设置不同的内存限制。 <!-- src:kp-010-06 -->

### 10.3.4 maintenance_work_mem：维护操作的「专用工作台」

maintenance_work_mem 用于 VACUUM、CREATE INDEX、ALTER TABLE 等维护操作。这些操作通常需要较大的内存，而且不是日常操作，不需要设得太大。

**配置原则**：

- **起点**：设为 shared_buffers 的 1/4 或 1/5，例如 shared_buffers=8GB 时，maintenance_work_mem 可设为 2GB
- **最高建议**：不要超过系统内存的 50%，否则可能影响其他进程
- **特点**：维护操作不频繁，可以设得比 work_mem 大，但总消耗仍是受限的