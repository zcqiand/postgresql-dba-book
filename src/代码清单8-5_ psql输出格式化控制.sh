# \pset format：设置输出格式（aligned/unasigned/html/csv等）
postgres=# \pset format aligned

# \x：开启/关闭扩展显示模式（查看宽表时非常有用）
postgres=# \x

# \pset border：设置边框样式（0=无边框，1=内部边框，2=全部边框）
postgres=# \pset border 2

# 导出为CSV格式
postgres=# \pset format csv
postgres=# \o /path/to/output.csv
postgres=# SELECT * FROM users;
postgres=# \o