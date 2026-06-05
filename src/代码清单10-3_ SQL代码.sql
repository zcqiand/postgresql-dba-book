-- 查看参数的上下文信息
SELECT name, setting, unit, context, vartype, boot_val
FROM pg_settings
WHERE name IN ('shared_buffers', 'work_mem', 'max_connections')
ORDER BY name;


**表10-1 参数上下文类型说明**

| 上下文类型 | 含义 | 修改方式 | 生效范围 |
|-----------|------|----------|----------|
| internal | 编译时固定，不可修改 | 无 | 整个集群 |
| postmaster | 需要重启才能生效 | 修改 postgresql.conf + 重启 | 整个集群 |
| sighup | 发送 SIGHUP 信号即可生效 | pg_ctl reload 或 kill -HUP | 整个集群 |
| superuser | 超级用户可以在会话中修改 | SET 命令 | 当前会话或当前事务 |
| user | 任何用户可以在会话中修改 | SET 命令 | 当前会话或当前事务 |

> **实战提示**：调参时先查 context 列，如果是 postmaster 就要准备重启窗口；如果是 sighup 可以在线修改；superuser 或 user 的参数可以会话级临时调整。 <!-- src:kp-010-07 -->

### 10.2.3 pg_settings：参数查询的系统视图

pg_settings 是 PostgreSQL 提供的系统视图，存储了所有参数的详细信息。每个字段都有其用途：