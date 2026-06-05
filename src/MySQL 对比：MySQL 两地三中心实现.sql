-- MySQL 半同步复制配置（主中心到同城备份）
-- 需要安装 rpl_semi_sync_master 和 rpl_semi_sync_slave 插件
INSTALL PLUGIN rpl_semi_sync_master SONAME 'semisync_master.so';
INSTALL PLUGIN rpl_semi_sync_slave SONAME 'semisync_slave.so';

SET GLOBAL rpl_semi_sync_master_timeout = 1000;  -- 超时 1 秒
SET GLOBAL rpl_semi_sync_master_wait_point = AFTER_SYNC;  -- 同步后提交

-- MySQL Global Transaction Identifier (GTID) 用于简化复制管理
SET GTID_MODE = ON;
SET ENFORCE_GTID_CONSISTENCY = ON;

-- PostgreSQL 两地三中心推荐配置：
-- 主中心 ↔ 同城备份：同步流复制（synchronous_streaming）
-- 主中心 ↔ 异地灾备：异步流复制（async streaming）+ pg_archiver 备份