# 定义变量
postgres=# \set schema_name 'public'
postgres=# \set table_name 'users'

# 读取变量：使用:变量名语法
postgres=# SELECT count(*) FROM :schema_name.:table_name;

# 条件分支（psql 9.0+支持）
postgres=# \if :show_details
postgres=#     SELECT * FROM orders;
postgres=# \else
postgres=#     SELECT count(*) FROM orders;
postgres=# \endif