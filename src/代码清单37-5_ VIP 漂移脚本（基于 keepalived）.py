#!/usr/bin/env python3
"""
VIP 漂移脚本：用于 PostgreSQL 多数据中心故障转移
配合 keepalived 使用，当主库不可达时自动漂移 VIP 到从库
"""
import subprocess
import sys
import time
import logging

logging.basicConfig(level=logging.INFO, format='%(asctime)s - %(levelname)s - %(message)s')
logger = logging.getLogger(__name__)

PATRONI_API = "http://localhost:8008"
PRIMARY_CHECK_INTERVAL = 5

def get_patroni_leader():
    """通过 Patroni REST API 获取当前 leader"""
    try:
        result = subprocess.run(
            ["curl", "-s", f"{PATRONI_API}/leader"],
            capture_output=True, text=True, timeout=5
        )
        return result.stdout.strip()
    except Exception as e:
        logger.error(f"获取 Patroni leader 失败: {e}")
        return None

def check_postgresql_health(host, port=5432):
    """检查 PostgreSQL 是否可达"""
    try:
        result = subprocess.run(
            ["pg_isready", "-h", host, "-p", str(port), "-U", "postgres"],
            capture_output=True, text=True, timeout=5
        )
        return result.returncode == 0
    except Exception as e:
        logger.warning(f"PostgreSQL 健康检查失败 {host}:{port}: {e}")
        return False

def get_replication_status():
    """获取复制状态"""
    try:
        sql = """
        SELECT client_addr, state, sent_lsn, write_lsn, flush_lsn, replay_lsn
        FROM pg_stat_replication;
        """
        result = subprocess.run(
            ["sudo", "-u", "postgres", "psql", "-t", "-c", sql],
            capture_output=True, text=True, timeout=10
        )
        return result.stdout.strip()
    except Exception as e:
        logger.error(f"获取复制状态失败: {e}")
        return None

def promote_standby():
    """将备用节点提升为新主库"""
    try:
        logger.info("正在提升备用节点为新主库...")
        subprocess.run(["sudo", "-u", "postgres", "pg_ctl", "promote", "-D", "/var/lib/postgresql/18/main"],
                      capture_output=True, text=True, timeout=30)
        logger.info("备用节点已提升为新主库")
        return True
    except Exception as e:
        logger.error(f"提升失败: {e}")
        return False

def monitor_and_failover():
    """监控主库状态并在必要时执行故障转移"""
    while True:
        leader = get_patroni_leader()
        
        if leader:
            # 检查 leader 节点的 PostgreSQL 是否健康
            if check_postgresql_health(leader):
                logger.debug(f"主库 {leader} 健康")
            else:
                logger.warning(f"主库 {leader} 不健康，执行故障转移...")
                if promote_standby():
                    logger.info("故障转移完成")
        else:
            logger.warning("无法获取 leader 节点信息")
        
        # 输出复制状态
        replication_info = get_replication_status()
        if replication_info:
            logger.info(f"复制状态:\n{replication_info}")
        
        time.sleep(PRIMARY_CHECK_INTERVAL)

if __name__ == "__main__":
    logger.info("启动 PostgreSQL VIP 漂移监控...")
    try:
        monitor_and_failover()
    except KeyboardInterrupt:
        logger.info("监控已停止")
        sys.exit(0)