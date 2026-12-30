# PostgreSQL DBA in Practice: A Transition Guide from Developer to Database Expert - Code Listings

## 📖 Buy the Book · 购买本书

This repository is the companion code for the book. All editions & purchase links: **[https://author.xiangru.uk/books/postgresql](https://author.xiangru.uk/books/postgresql)**

- Kindle (English): https://www.amazon.com/dp/B0HVXFMQPM
- Kindle (日本語): https://www.amazon.co.jp/dp/B0HVXCFCN4
- Kindle（繁體中文）: https://www.amazon.com/dp/B0H4WP4QK5
- Paperback (English): https://www.amazon.com/dp/B0HV81M6H2
- Paperback (日本語): https://www.amazon.co.jp/dp/B0HV8N25SY

English | [日本語](README.ja.md) | [简体中文](README.zh-CN.md) | [繁體中文](README.zh-TW.md) | [Deutsch](README.de.md) | [Español](README.es.md)

## About This Book

This book is for engineers transitioning from development roles to PostgreSQL DBA. Built around a three-stage structure of "concept → code → decision framework" and a MySQL-comparison approach to learning, it takes you through the capability leap from developer to database expert — not a command reference, but a hands-on guide that truly teaches you how to make decisions.

The book follows the DBA capability model (Lv.1–Lv.5) as its main thread. Based on PostgreSQL 18.4, it covers the full capability map: installation and connection, advanced SQL, index tuning, backup and recovery (PITR), high availability (Patroni), monitoring and alerting (Prometheus + Grafana), and operations SOPs. Every technical point gives the decision basis for "when to use it / why", rather than listing best practices; Volumes 4 and 5 are two complete production-grade hands-on projects — a database hands-on project for an inspection business system and a high-availability architecture hands-on project for an identity platform. If you are transitioning from development to DBA, moving from MySQL to PostgreSQL, or a backend developer who wants to fill in production-grade database operations skills, this book is for you.

## What Makes This Book Different

**First, MySQL-comparison learning.** Using your existing MySQL experience as a reference, it points out the similarities and differences in SQL syntax, configuration, and operational mechanisms, so engineers with a database background can get up to speed with PostgreSQL quickly.

**Second, decision-framework driven.** Every technical point gives the basis for judging "when to use it / why", teaching you to make decisions rather than memorize best practices.

**Third, two major production-grade hands-on projects.** The inspection business system (data models, table partitioning and capacity planning, read-write separation and high-availability load testing) and the identity platform (multi-tenant isolation, disaster recovery tiers and cross-datacenter token replication, end-to-end load testing and fault drills, automated inspection) run through Volumes 4 and 5.

**Fourth, production risk awareness runs through the whole book.** High-risk operations involving ALTER SYSTEM, Patroni failover, and backup and recovery all come with risk warnings, brought together in the operations SOP and automated inspection.

## Case Repositories

| Repository | Description |
| :--- | :--- |
| [lab-management-system-springboot](https://github.com/zcqiand/lab-management-system-springboot) @ v0.1.47-20260926 | An inspection business system built on Java 21 / Spring Boot 3.4.1 / PostgreSQL 18; the business vehicle for the Volume 4 database hands-on project (data models, partitioning, report pipeline consistency, and high-availability load testing) |
| [saas-identity-platform-springboot](https://github.com/zcqiand/saas-identity-platform-springboot) @ v0.2.34-20260926 | A SaaS multi-tenant multi-app identity platform built on Java 21 / Spring Boot 3.4.0 / PostgreSQL 18; the business vehicle for the Volume 5 high-availability architecture hands-on project (disaster recovery tiers, token replication, and fault drills) |

> The companion case repositories are standalone runnable projects with frozen tags and complete tests and CI: clone and run.

## About the Code Listings

All code listings from the book are collected in this directory, corresponding to the "代码清单 N-M" (Listing N-M) caption blocks in the manuscript.

### Environment

```bash
# Requirements: PostgreSQL 18 (start an instance with one Docker command, or install it with apt on Ubuntu 24.04 LTS as described in Chapter 1)
docker run --name pg18-book -e POSTGRES_PASSWORD=pg123456 -p 5432:5432 -d postgres:18
psql -h localhost -U postgres -c "SELECT version();"
# Running a single SQL listing: execute the listing file directly with psql -f
psql -h localhost -U postgres -f "src/代码清单1-4_ 创建techtrade库与基础表.sql"
# Note: some SQL listings depend on tables created earlier in the book; execute them in chapter order
# For bash-type listings (installation, backup and recovery, Patroni, monitoring), verify step by step in a test environment per the book before using them in production
```

### Directory Structure

```
src/
├── 代码清单1-* … 代码清单42-*   # Chapters 1-42, 476 listing files in total (named 「代码清单N-M_ 描述.扩展名」, i.e. ListingN-M_description.ext)
└── extracted_code_manifest.json   # Index of all listings (title/lang/chapter_file/line/extracted_file/source)
```
