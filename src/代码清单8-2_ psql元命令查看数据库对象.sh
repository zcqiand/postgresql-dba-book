# \l 或 \list：列出所有数据库（相当于MySQL的 SHOW DATABASES）
postgres=# \l

# \dn 或 \dn+：列出所有Schema
postgres=# \dn

# \du 或 \du+：列出所有用户/角色
postgres=# \du

# \dp 或 \dp+：列出所有表及其权限信息
postgres=# \dp

# \d 或 \d+：列出当前Schema下所有表、视图、序列
postgres=# \d

# \d 表名：查看某个表的完整结构
postgres=# \d users
# 输出包含：列信息、约束、索引、引用关系

# \di：列出所有索引
postgres=# \di

# \ds：列出所有序列
postgres=# \ds

# \df：列出所有函数
postgres=# \df