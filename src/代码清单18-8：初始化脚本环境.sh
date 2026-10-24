# 创建脚本和日志目录
sudo mkdir -p /opt/pg_scripts
sudo mkdir -p /var/log/pg_auto

# 设置权限（仅 postgres 用户可读写）
sudo chown postgres:postgres /opt/pg_scripts
sudo chown postgres:postgres /var/log/pg_auto

# 配置 .pgpass（使用代码清单18-1的内容）
sudo -u postgres bash -c 'cat > ~/.pgpass << EOF
10.0.1.10:5432:techtrade:dba_backup:<备份用户密码>
10.0.1.10:5432:techtrade:dba_monitor:<监控用户密码>
10.0.1.10:5432:techtrade:dba_maint:<维护用户密码>
EOF
chmod 0600 ~/.pgpass'

# 将代码清单18-2至18-4的脚本复制到 /opt/pg_scripts/
# 并赋予执行权限
sudo chmod +x /opt/pg_scripts/pg_*.sh