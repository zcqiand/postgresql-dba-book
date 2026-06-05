# 1. 装编译工具链
sudo apt install -y gcc make libreadline-dev zlib1g-dev

# 2. 下载并解压源码
wget https://ftp.postgresql.org/pub/source/v18.4/postgresql-18.4.tar.gz
tar -xzf postgresql-18.4.tar.gz
cd postgresql-18.4

# 3. 配置并编译（--prefix 指定安装目录，--with-openssl 启用 SSL）
./configure --prefix=/usr/local/pgsql18 --with-openssl
make -j$(nproc)
sudo make install

# 4. 创建 postgres 用户和数据目录
sudo useradd -m -s /bin/bash postgres
sudo mkdir -p /usr/local/pgsql18/data
sudo chown postgres:postgres /usr/local/pgsql18/data

# 5. 初始化数据目录（关键步骤！跳过则 pg_ctl start 报错）
sudo -u postgres /usr/local/pgsql18/bin/initdb -D /usr/local/pgsql18/data

# 6. 启动（用 pg_ctl 而非 systemd，源码安装不生成 service 单元）
sudo -u postgres /usr/local/pgsql18/bin/pg_ctl -D /usr/local/pgsql18/data -l /usr/local/pgsql18/logfile start