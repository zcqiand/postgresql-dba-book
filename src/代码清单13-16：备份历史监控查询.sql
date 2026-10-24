SELECT
    backup_label,
    TO_CHAR(backup_start_time, 'YYYY-MM-DD HH24:MI:SS') as start_time,
    TO_CHAR(backup_end_time, 'YYYY-MM-DD HH24:MI:SS') as end_time
FROM pg_backup_history
ORDER BY backup_end_time DESC
LIMIT 5;