# pgAudit 必须在 shared_preload_libraries 中加载
# 默认值：''（空）  推荐值：'pgaudit'
# 只执行 CREATE EXTENSION 不预加载会报错