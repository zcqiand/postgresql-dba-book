-- 配置延迟复制：recovery_min_apply_delay 指定延迟时间
ALTER SYSTEM SET recovery_min_apply_delay = '10min';
SELECT pg_reload_conf();
-- 或在恢复时指定
restore_command = '...'
recovery_min_apply_delay = '1h'