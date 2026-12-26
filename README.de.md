# PostgreSQL DBA in der Praxis: Ein Umstiegsleitfaden vom Entwickler zum Datenbankexperten - Codelistings

[English](README.md) | [日本語](README.ja.md) | [简体中文](README.zh-CN.md) | [繁體中文](README.zh-TW.md) | Deutsch | [Español](README.es.md)

## Über dieses Buch

Dieses Buch richtet sich an Ingenieure, die von der Entwicklungsrolle zum PostgreSQL-DBA wechseln. Als Leitlinie dienen eine dreistufige Struktur aus „Konzept → Code → Entscheidungsrahmen“ und ein Lernansatz im Vergleich mit MySQL; so begleitet es Sie beim Kompetenzsprung vom Entwickler zum Datenbankexperten – kein Befehlsnachschlagewerk, sondern ein Praxisleitfaden, der Ihnen wirklich das Entscheiden beibringt.

Das Buch folgt als roten Faden dem DBA-Kompetenzmodell (Lv.1–Lv.5). Auf Basis von PostgreSQL 18.4 deckt es die vollständige Kompetenzlandkarte ab: Installation und Verbindung, fortgeschrittenes SQL, Index-Tuning, Backup und Wiederherstellung (PITR), Hochverfügbarkeit (Patroni), Monitoring und Alarmierung (Prometheus + Grafana) sowie Betriebs-SOPs. Zu jedem technischen Punkt wird die Entscheidungsgrundlage „Wann einsetzen / Warum“ geliefert, statt Best Practices aufzulisten; Band 4 und Band 5 sind zwei vollständige produktionsreife Praxisprojekte – ein Datenbank-Praxisprojekt für ein Inspektionsgeschäftssystem und ein Hochverfügbarkeits-Architekturprojekt für eine Identitätsplattform. Wenn Sie von der Entwicklung zum DBA wechseln, von MySQL auf PostgreSQL umsteigen oder als Backend-Entwickler Ihre Fähigkeiten im produktionsnahen Datenbankbetrieb ausbauen möchten, ist dieses Buch für Sie geeignet.

## Merkmale dieses Buchs

**Erstens: Lernen im Vergleich mit MySQL.** Aufbauend auf vorhandener MySQL-Erfahrung werden Gemeinsamkeiten und Unterschiede in SQL-Syntax, Konfiguration und Betriebsmechanismen gegenübergestellt, damit Ingenieure mit Datenbankhintergrund schnell mit PostgreSQL vertraut werden.

**Zweitens: Entscheidungsrahmen als Antrieb.** Zu jedem technischen Punkt gibt es die Beurteilungsgrundlage „Wann einsetzen / Warum“ – Sie lernen zu entscheiden, statt Best Practices auswendig zu lernen.

**Drittens: zwei große produktionsreife Praxisprojekte.** Das Inspektionsgeschäftssystem (Datenmodelle, Tabellenpartitionierung und Kapazitätsplanung, Lese-/Schreibtrennung und Hochverfügbarkeits-Lasttests) und die Identitätsplattform (Multi-Tenant-Isolation, Disaster-Recovery-Stufen und zentrumsübergreifende Token-Replikation, End-to-End-Lasttests und Fehlerübungen, automatisierte Inspektion) ziehen sich durch Band 4 und Band 5.

**Viertens: Risikobewusstsein für den Produktivbetrieb zieht sich durch das ganze Buch.** Bei risikoreichen Operationen wie ALTER SYSTEM, Patroni-Failover sowie Backup und Wiederherstellung gibt es jeweils Risikohinweise, gebündelt in Betriebs-SOPs und automatisierter Inspektion.

## Fall-Repositories

| Repository | Beschreibung |
| :--- | :--- |
| [lab-management-system-springboot](https://github.com/zcqiand/lab-management-system-springboot) @ v0.1.47-20260926 | Ein Inspektionsgeschäftssystem auf Basis von Java 21 / Spring Boot 3.4.1 / PostgreSQL 18; der fachliche Träger des Datenbank-Praxisprojekts in Band 4 (Datenmodelle, Partitionierung, Konsistenz der Berichtskette und Hochverfügbarkeits-Lasttests) |
| [saas-identity-platform-springboot](https://github.com/zcqiand/saas-identity-platform-springboot) @ v0.2.34-20260926 | Eine SaaS-Identitätsplattform mit mehreren Mandanten und mehreren Anwendungen auf Basis von Java 21 / Spring Boot 3.4.0 / PostgreSQL 18; der fachliche Träger des Hochverfügbarkeits-Architekturprojekts in Band 5 (Disaster-Recovery-Stufen, Token-Replikation und Fehlerübungen) |

> Die begleitenden Fall-Repositories sind eigenständig lauffähige Projekte mit eingefrorenen Tags, vollständigen Tests und CI: Klonen und loslegen.

## Zu den Codelistings

Alle Codelistings des Buchs sind in diesem Verzeichnis gesammelt und entsprechen den „代码清单 N-M“ (Listing N-M)-Titelblöcken im Manuskript.

### Laufzeitumgebung

```bash
# Anforderungen: PostgreSQL 18 (eine Instanz mit einem Docker-Befehl starten oder gemäß Kapitel 1 mit apt auf Ubuntu 24.04 LTS installieren)
docker run --name pg18-book -e POSTGRES_PASSWORD=pg123456 -p 5432:5432 -d postgres:18
psql -h localhost -U postgres -c "SELECT version();"
# Ein einzelnes SQL-Listing ausführen: die Listing-Datei direkt mit psql -f ausführen
psql -h localhost -U postgres -f "src/代码清单1-4_ 创建techtrade库与基础表.sql"
# Hinweis: Einige SQL-Listings hängen von Tabellen ab, die früher im Buch angelegt wurden; führen Sie sie in Kapitelreihenfolge aus
# Bash-Listings (Installation, Backup und Wiederherstellung, Patroni, Monitoring) gemäß den Buchschritten in einer Testumgebung Schritt für Schritt prüfen, bevor Sie sie in der Produktion einsetzen
```

### Verzeichnisstruktur

```
src/
├── 代码清单1-* … 代码清单42-*   # Kapitel 1-42, insgesamt 480 Listing-Dateien (Benennung 「代码清单N-M_ 描述.扩展名」, d. h. ListingN-M_description.ext)
└── extracted_code_manifest.json   # Index aller Listings (title/lang/chapter_file/line/extracted_file/source)
```
