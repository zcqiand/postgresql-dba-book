SHOW shared_buffers;
SELECT pg_size_pretty(current_setting('shared_buffers')::bigint);