# Ubuntu 24.04 安装ora2pg
sudo apt-get install -y ora2pg

# 生成迁移报告（预览）
ora2pg -p migration_report -i /path/to/ora2pg.conf

# 执行迁移
ora2pg -t COPY -o output.sql -b ./tables -a