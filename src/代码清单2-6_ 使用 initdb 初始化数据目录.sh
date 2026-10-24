# 场景 A：yum/dnf 安装后的显式初始化
sudo -u postgres /usr/pgsql-18/bin/initdb -D /var/lib/pgsql/18/data --locale=C

# 场景 B：源码安装后或自定义 PGDATA 路径
sudo -u postgres /usr/local/pgsql18/bin/initdb -D /usr/local/pgsql18/data --locale=C

# 常用参数：--encoding=UTF8、--auth=scram-sha-256（PG 14+ 默认）
sudo -u postgres /usr/pgsql-18/bin/initdb -D /var/lib/pgsql/18/data \
    --encoding=UTF8 --auth=scram-sha-256

# 验证 PGDATA 目录已生成
ls -la /var/lib/pgsql/18/data/