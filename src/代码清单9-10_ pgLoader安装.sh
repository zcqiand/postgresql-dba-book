# Ubuntu 24.04 安装pgLoader
sudo apt-get update
sudo apt-get install -y pgloader

# 或者通过源码编译安装（获取最新版本）
git clone https://github.com/dimitri/pgloader.git
cd pgloader
make pgloader
sudo cp build/pgloader /usr/local/bin/