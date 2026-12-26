# PostgreSQL DBA 实战：从开发到数据库专家的转型指南 - 代码清单

[English](README.md) | [日本語](README.ja.md) | 简体中文 | [繁體中文](README.zh-TW.md) | [Deutsch](README.de.md) | [Español](README.es.md)

## 关于本书

本书面向从开发岗位转型 PostgreSQL DBA 的工程师，以「概念 → 代码 → 决策框架」的三段式结构与 MySQL 对比式学习为设计主线，带你完成从开发者到数据库专家的能力跃迁——不是命令手册，而是真正教你做决策的实战指南。

全书以 DBA 能力模型（Lv.1—Lv.5）为主线，基于 PostgreSQL 18.4，覆盖安装连接、SQL 进阶、索引调优、备份恢复（PITR）、高可用（Patroni）、监控告警（Prometheus + Grafana）与运维 SOP 的完整能力图谱，每个技术点都给出「什么时候用 / 为什么」的决策依据，而非罗列最佳实践；卷四、卷五为两大完整生产级实战项目——检测业务系统数据库实战与身份平台高可用架构实战。如果你正在从开发转型 DBA、从 MySQL 转向 PostgreSQL，或是希望补齐生产级数据库运维能力的后端开发者，这本书适合你。

## 本书特点

**第一，MySQL 对比式学习。** 利用既有的 MySQL 经验作对照，标注两者在 SQL 语法、配置与运维机制上的异同，让有数据库基础的工程师快速上手 PostgreSQL。

**第二，决策框架驱动。** 每个技术点都给「什么时候用 / 为什么」的判断依据，教你做决策而非死记最佳实践。

**第三，两大生产级实战项目。** 检测业务系统（数据模型、表分区与容量规划、读写分离与高可用压测）与身份平台（多租户隔离、容灾分级与令牌跨中心复制、全链路压测与故障演练、巡检自动化）贯穿卷四、卷五。

**第四，生产风险意识贯穿全书。** 涉及 ALTER SYSTEM、Patroni 切换、备份恢复的高危操作均附风险提示，收于运维 SOP 与巡检自动化。

## 案例仓库

| 仓库名 | 说明 |
| :--- | :--- |
| [lab-management-system-springboot](https://github.com/zcqiand/lab-management-system-springboot) @ v0.1.47-20260926 | 基于 Java 21 / Spring Boot 3.4.1 / PostgreSQL 18 的检测业务系统，是卷四数据库实战项目（数据模型、分区、报告链路一致性与高可用压测）的业务载体 |
| [saas-identity-platform-springboot](https://github.com/zcqiand/saas-identity-platform-springboot) @ v0.2.34-20260926 | 基于 Java 21 / Spring Boot 3.4.0 / PostgreSQL 18 的SaaS 多租户多应用身份平台，是卷五高可用架构实战项目（容灾分级、令牌复制与故障演练）的业务载体 |

> 配套案例仓库为独立可跑工程，已冻结 tag，含完整测试与 CI，clone 即跑。

## 代码清单说明

本书所有代码清单均收录于本目录，对应书稿中「代码清单 N-M」标题块。

### 运行环境

```bash
# 环境要求：PostgreSQL 18（可用 Docker 一键起实例，或按第 1 章在 Ubuntu 24.04 LTS 上用 apt 安装）
docker run --name pg18-book -e POSTGRES_PASSWORD=pg123456 -p 5432:5432 -d postgres:18
psql -h localhost -U postgres -c "SELECT version();"
# 运行单个 SQL 清单：用 psql -f 直接执行清单文件
psql -h localhost -U postgres -f "src/代码清单1-4_ 创建techtrade库与基础表.sql"
# 注意：部分 SQL 清单依赖书中前文创建的库表，请按章节顺序执行
# bash 类清单（安装、备份恢复、Patroni、监控）按书中步骤在测试环境逐条验证后再上生产
```

### 目录结构

```
src/
├── 代码清单1-* … 代码清单42-*   # 第 1-42 章，共 476 个清单文件（命名「代码清单N-M_ 描述.扩展名」）
└── extracted_code_manifest.json   # 全部清单索引（title/lang/chapter_file/line/extracted_file/source）
```
