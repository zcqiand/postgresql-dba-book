# 建案例库；-U 按你的环境替换超级用户名
createdb -U postgres lab_mgmt

# 进入并确认版本：本章 DDL 与统计视图行为均以 18.4 为前提
psql -U postgres -d lab_mgmt -c "SELECT version();"