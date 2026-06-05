# PostgreSQL DBA 实战 代码清单

本书配套代码，534个代码块，覆盖PostgreSQL 18.4。

## 目录结构

```
src/
├── bash/           # Shell脚本（部署、运维）
├── sql/            # SQL脚本（DDL/DML/查询）
├── python/         # Python脚本（自动化、Patroni配置）
├── yaml/           # 配置文件（Patroni、监控）
├── ini/            # 配置文件（PostgreSQL参数）
├── json/           # JSON配置示例
└── haproxy/        # HAProxy配置
```

## 代码统计

| 语言 | 数量 |
|------|------|
| SQL | 264 |
| Bash | 231 |
| YAML | 6 |
| INI | 5 |
| Python | 5 |
| JSON | 5 |
| Text | 11 |
| 其他 | 7 |

## 章节覆盖

| 章节 | 内容 |
|------|------|
| 001-010 | PostgreSQL基础与环境搭建 |
| 011-020 | 核心运维（连接池、WAL、备份、高可用） |
| 021-030 | 进阶运维（性能优化、读写分离、逻辑复制） |
| 031-036 | 电商实战（监控、故障诊断、商品库、订单系统） |
| 037-042 | 金融实战（容灾架构、Patroni、异地同步、完本） |

## 使用说明

代码按章节组织，每个代码清单可通过章节号在对应.md文件中找到完整上下文。

**主要脚本**：
- `bash/deploy_patroni.sh` - Patroni集群部署
- `bash/setup_monitoring.sh` - 监控体系部署
- `python/patroni_config.py` - Patroni配置生成
- `sql/techtrade_schema.sql` - TechTrade数据库Schema

## 版本要求

- PostgreSQL: 18.4+
- Patroni: 4.x+
- PgBouncer: 1.23+
- Python: 3.10+