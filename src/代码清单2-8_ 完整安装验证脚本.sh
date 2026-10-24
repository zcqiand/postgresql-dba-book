#!/bin/bash
# PostgreSQL 18.4 一键安装验证脚本（Ubuntu 24.04）
# 预计耗时：3-5 分钟

set -e  # 任何命令失败立即退出

# 步骤 1-2：环境准备
echo "[1/8] 更新包索引..."
sudo apt update -qq
sudo apt install -y -qq curl gnupg ca-certificates

# 步骤 3：添加 PGDG 仓库
echo "[3/8] 添加 PGDG 仓库..."
sudo install -d /usr/share/postgresql-common/pgdg
curl -fsSL https://www.postgresql.org/media/keys/ACCC4CF8.asc | \
    sudo gpg --dearmor -o /usr/share/postgresql-common/pgdg/apt.postgresql.org.asc
echo "deb [signed-by=/usr/share/postgresql-common/pgdg/apt.postgresql.org.asc] https://apt.postgresql.org/pub/repos/apt noble-pgdg main" | \
    sudo tee /etc/apt/sources.list.d/pgdg.list
sudo apt update -qq

# 步骤 4：安装
echo "[4/8] 安装 postgresql-18..."
sudo apt install -y -qq postgresql-18 postgresql-client-18

# 步骤 5-6：启动并验证
echo "[5/8] 启动服务..."
sudo systemctl start postgresql
sudo systemctl enable postgresql
echo "[6/8] 验证服务..."
sudo systemctl is-active postgresql

# 步骤 7：连接 psql 并执行查询
echo "[7/8] 连接 psql..."
sudo -u postgres psql <<'EOF'
SELECT version();
SELECT current_database();
SELECT current_user;
SELECT now();
CREATE TABLE IF NOT EXISTS install_check (
    id SERIAL PRIMARY KEY,
    installed_at TIMESTAMP DEFAULT now(),
    note TEXT
);
INSERT INTO install_check (note) VALUES ('PostgreSQL 18.4 安装成功');
SELECT * FROM install_check;
DROP TABLE install_check;
EOF

echo "[8/8] 安装完成！"