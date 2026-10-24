# 确认 PostgreSQL 集群状态
pg_isready -h pg-master -p 5432
pg_isready -h pg-replica1 -p 5432
pg_isready -h pg-replica2 -p 5432

# 创建 TechTrade 数据库和用户
psql -h pg-master -c "CREATE DATABASE techtrade OWNER app_user;"

# 创建应用表结构
psql -h pg-master -d techtrade << 'EOSQL'
CREATE TABLE IF NOT EXISTS orders (
    id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL DEFAULT 1,
    total_price DECIMAL(10,2) NOT NULL,
    status VARCHAR(20) DEFAULT 'pending',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS products (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    stock INTEGER NOT NULL DEFAULT 0
);
EOSQL

# 验证
psql -h pg-master -d techtrade -c "\dt"