# 教学草案：脚本文件 menus_load.sql 内容即 40-3 的联查语句，
# 把用户名行换成参数化形式：'load_user_' || lpad(:uid::text, 4, '0')，
# 脚本头部加 \set uid random(1, 5000)
$ pgbench -c 32 -j 8 -T 300 -f menus_load.sql identity_saas
# 开跑期间另开会话盯双花窗口（39-5 同款）：
$ psql -d identity_saas -c "SELECT application_name, replay_lag FROM pg_stat_replication;"