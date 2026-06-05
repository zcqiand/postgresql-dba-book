# 方式1：-f参数执行脚本文件
psql -f /path/to/your_script.sql

# 方式2：在psql交互界面中用 \i 包含脚本
postgres=# \i /path/to/your_script.sql

# 方式3：使用变量注入动态参数
# -v 设置psql变量，在SQL中用 :变量名 引用
psql -d techtrade -v schema_name=public -v table_name=users -c "SELECT count(*) FROM :schema_name.:table_name;"