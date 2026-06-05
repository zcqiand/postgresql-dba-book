-- 查看 effective_cache_size
SHOW effective_cache_size;

-- 分析查询计划，验证是否使用了索引
EXPLAIN (ANALYZE, BUFFERS) SELECT * FROM orders WHERE customer_id = 100;


**MySQL 对比**：MySQL 没有 effective_cache_size 的等效参数。MySQL 的查询优化器依赖 innodb_buffer_pool_size 来估算缓存命中率，而 PG 用 effective_cache_size 估算的是 OS 层面的缓存，不是 PG 内部的缓存。 <!-- src:kp-010-06 -->

**表10-2 PostgreSQL核心内存参数速查表**

| 参数名 | 默认值 | 推荐范围 | 作用 | 风险提示 |
|--------|-------|---------|------|---------|
| shared_buffers | 128MB | 系统内存 20-30% | 数据页缓存 | 超过 80% RAM 可能触发 swap |
| work_mem | 4MB | 4MB-1GB | 排序/哈希/位图操作 | 并发时 × 连接数可能超内存 |
| maintenance_work_mem | 64MB | 512MB-4GB | VACUUM/索引创建 | 不宜超过系统内存 50% |
| effective_cache_size | 4GB | 系统内存 75% | 查询计划器估算 | 不是实际分配，可设大 |

## 10.4 参数调优实战：从理论到生产配置

### 10.4.1 调参方法论：为什么网上模板不能直接用

网上流传的「PostgreSQL 最佳配置」模板通常是这样的：