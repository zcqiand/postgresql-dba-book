# --forest 以层级结构显示 postmaster 与各 backend 的关系
ps -eo pid,ppid,user,cmd --forest | grep postgres