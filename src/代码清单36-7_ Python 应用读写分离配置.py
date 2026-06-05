from sqlalchemy import create_engine

# 写库连接（主库）
WRITE_ENGINE = create_engine(
    'postgresql+psycopg2://app_user:<你的密码>@192.168.1.100:5433/techtrade',
    pool_size=10, max_overflow=20
)

# 读库连接（从库，通过 HAProxy 轮询）
READ_ENGINE = create_engine(
    'postgresql+psycopg2://app_user:<你的密码>@192.168.1.100:5434/techtrade',
    pool_size=20, max_overflow=40
)

# 在事务中自动路由：
# - BEGIN TRANSACTION 后自动使用 WRITE_ENGINE
# - SELECT 语句自动使用 READ_ENGINE（需应用层实现路由逻辑）