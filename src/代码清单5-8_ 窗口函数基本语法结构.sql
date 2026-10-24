window_function() OVER (
    [PARTITION BY column(s)]   -- 分区：类似GROUP BY但不过滤行
    [ORDER BY column(s)]       -- 排序：决定窗口内行的顺序
    [ROWS/RANGE BETWEEN ...]   -- 窗口帧：定义计算范围
)