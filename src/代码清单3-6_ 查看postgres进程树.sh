# 使用 ps 查看 postgres 进程树，-H 表示以层级结构显示
# 这个命令可以清晰地看到 postmaster 与各 backend 进程的关系
ps -eo pid,ppid,user,cmd --forest | grep postgres