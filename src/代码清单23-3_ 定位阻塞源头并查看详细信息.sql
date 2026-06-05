-- 步骤1：找出所有被阻塞的会话及其阻塞源
SELECT blocked.pid AS 被阻塞进程,
       blocked.query AS 被阻塞查询,
       blocked.wait_event AS 等待事件,
       now() - blocked.query_start AS 等待时长,
       blocker.pid AS 阻塞源进程,
       blocker.query AS 阻塞源查询,
       blocker.state AS 阻塞源状态
FROM pg_stat_activity blocked
JOIN LATERAL pg_blocking_pids(blocked.pid) AS block_pid(pid) ON true
JOIN pg_stat_activity blocker ON blocker.pid = block_pid.pid
WHERE blocked.wait_event_type = 'Lock'
ORDER BY blocked.query_start;

-- 步骤2：如果需要终止阻塞源（谨慎操作）
-- SELECT pg_terminate_backend(<阻塞源进程ID>);