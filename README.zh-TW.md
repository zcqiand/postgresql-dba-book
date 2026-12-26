# PostgreSQL DBA 實戰：從開發到資料庫專家的轉型指南 - 程式碼清單

[English](README.md) | [日本語](README.ja.md) | [简体中文](README.zh-CN.md) | 繁體中文 | [Deutsch](README.de.md) | [Español](README.es.md)

## 關於本書

本書面向從開發崗位轉型 PostgreSQL DBA 的工程師，以「概念 → 程式碼 → 決策框架」的三段式結構與 MySQL 對比式學習為設計主線，帶你完成從開發者到資料庫專家的能力躍遷——不是命令手冊，而是真正教你做決策的實戰指南。

全書以 DBA 能力模型（Lv.1—Lv.5）為主線，基於 PostgreSQL 18.4，覆蓋安裝連線、SQL 進階、索引調優、備份恢復（PITR）、高可用（Patroni）、監控告警（Prometheus + Grafana）與運維 SOP 的完整能力圖譜，每個技術點都給出「什麼時候用 / 為什麼」的決策依據，而非羅列最佳實踐；卷四、卷五為兩大完整生產級實戰專案——檢測業務系統資料庫實戰與身份平臺高可用架構實戰。如果你正在從開發轉型 DBA、從 MySQL 轉向 PostgreSQL，或是希望補齊生產級資料庫運維能力的後端開發者，這本書適合你。

## 本書特點

**第一，MySQL 對比式學習。** 利用既有的 MySQL 經驗作對照，標註兩者在 SQL 語法、設定與運維機制上的異同，讓有資料庫基礎的工程師快速上手 PostgreSQL。

**第二，決策框架驅動。** 每個技術點都給「什麼時候用 / 為什麼」的判斷依據，教你做決策而非死記最佳實踐。

**第三，兩大生產級實戰專案。** 檢測業務系統（資料模型、表分割槽與容量規劃、讀寫分離與高可用壓測）與身份平臺（多租戶隔離、容災分級與令牌跨中心複製、全鏈路壓測與故障演練、巡檢自動化）貫穿卷四、卷五。

**第四，生產風險意識貫穿全書。** 涉及 ALTER SYSTEM、Patroni 切換、備份恢復的高危操作均附風險提示，收於運維 SOP 與巡檢自動化。

## 案例倉庫

| 倉庫名 | 說明 |
| :--- | :--- |
| [lab-management-system-springboot](https://github.com/zcqiand/lab-management-system-springboot) @ v0.1.47-20260926 | 基於 Java 21 / Spring Boot 3.4.1 / PostgreSQL 18 的檢測業務系統，是卷四資料庫實戰專案（資料模型、分割槽、報告鏈路一致性與高可用壓測）的業務載體 |
| [saas-identity-platform-springboot](https://github.com/zcqiand/saas-identity-platform-springboot) @ v0.2.34-20260926 | 基於 Java 21 / Spring Boot 3.4.0 / PostgreSQL 18 的SaaS 多租戶多應用身份平臺，是卷五高可用架構實戰專案（容災分級、令牌複製與故障演練）的業務載體 |

> 配套案例倉庫為獨立可跑工程，已凍結 tag，含完整測試與 CI，clone 即跑。

## 程式碼清單說明

本書所有程式碼清單均收錄於本目錄，對應書稿中「程式碼清單 N-M」標題塊。

### 執行環境

```bash
# 环境要求：PostgreSQL 18（可用 Docker 一键起实例，或按第 1 章在 Ubuntu 24.04 LTS 上用 apt 安装）
docker run --name pg18-book -e POSTGRES_PASSWORD=pg123456 -p 5432:5432 -d postgres:18
psql -h localhost -U postgres -c "SELECT version();"
# 运行单个 SQL 清单：用 psql -f 直接执行清单文件
psql -h localhost -U postgres -f "src/代码清单1-4_ 创建techtrade库与基础表.sql"
# 注意：部分 SQL 清单依赖书中前文创建的库表，请按章节顺序执行
# bash 类清单（安装、备份恢复、Patroni、监控）按书中步骤在测试环境逐条验证后再上生产
```

### 目錄結構

```
src/
├── 代码清单1-* … 代码清单42-*   # 第 1-42 章，共 476 个清单文件（命名「代码清单N-M_ 描述.扩展名」）
└── extracted_code_manifest.json   # 全部清单索引（title/lang/chapter_file/line/extracted_file/source）
```
