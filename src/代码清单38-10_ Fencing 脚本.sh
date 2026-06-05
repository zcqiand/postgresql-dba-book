# 创建 fencing 脚本 /etc/patroni/post_promote.sh
cat | sudo tee /etc/patroni/post_promote.sh > /dev/null <<'EOF'
#!/bin/bash
# Patroni 晋升新主后，自动切断旧主的网络写入权限
FENCE_DEVICE="192.168.1.254"
FENCE_USER="admin"
FENCE_PASS="<你的PDU密码>"
OLD_PRIMARY_IP="$1"

PDU_PORT=$(echo "$OLD_PRIMARY_IP" | awk -F'.' '{print $4}')
/usr/bin/fence_apc_snmp -a "$FENCE_DEVICE" -l "$FENCE_USER" -p "$FENCE_PASS" -n "outlet=${PDU_PORT}" -o off
sleep 3
/usr/bin/fence_apc_snmp -a "$FENCE_DEVICE" -l "$FENCE_USER" -p "$FENCE_PASS" -n "outlet=${PDU_PORT}" -o on
EOF

sudo chmod +x /etc/patroni/post_promote.sh && sudo chown postgres:postgres /etc/patroni/post_promote.sh