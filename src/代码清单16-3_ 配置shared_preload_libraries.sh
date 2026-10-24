# 方法一：直接编辑 postgresql.conf
sudo -u postgres bash -c 'cat >> /var/lib/postgresql/18/main/postgresql.conf << EOF

# ===== pgAudit 审计配置 =====
shared_preload_libraries = '\''pgaudit'\''
EOF'

# 方法二：使用 ALTER SYSTEM（推荐，更安全）
sudo -u postgres psql -c "ALTER SYSTEM SET shared_preload_libraries = 'pgaudit';"