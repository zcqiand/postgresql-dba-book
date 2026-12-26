# PostgreSQL DBA en la práctica: Guía de transición de desarrollador a experto en bases de datos - Listados de código

[English](README.md) | [日本語](README.ja.md) | [简体中文](README.zh-CN.md) | [繁體中文](README.zh-TW.md) | [Deutsch](README.de.md) | Español

## Sobre este libro

Este libro está dirigido a ingenieros que pasan del puesto de desarrollador al de DBA de PostgreSQL. Toma como hilo conductor una estructura en tres etapas —«concepto → código → marco de decisión»— y un aprendizaje comparativo con MySQL, y te acompaña en el salto de capacidad de desarrollador a experto en bases de datos: no es un manual de comandos, sino una guía práctica que de verdad te enseña a tomar decisiones.

El libro sigue como hilo conductor el modelo de capacidades del DBA (Lv.1–Lv.5). Basado en PostgreSQL 18.4, cubre el mapa completo de capacidades: instalación y conexión, SQL avanzado, ajuste de índices, copia de seguridad y recuperación (PITR), alta disponibilidad (Patroni), monitorización y alertas (Prometheus + Grafana) y SOP de operaciones. Cada punto técnico aporta el criterio de decisión «cuándo usarlo / por qué», en lugar de enumerar prácticas recomendadas; los volúmenes cuatro y cinco son dos proyectos prácticos completos de nivel de producción: un proyecto de bases de datos para un sistema de negocio de inspección y un proyecto de arquitectura de alta disponibilidad para una plataforma de identidad. Si estás pasando del desarrollo al puesto de DBA, si migras de MySQL a PostgreSQL o eres un desarrollador de backend que quiere completar sus capacidades de operación de bases de datos de nivel de producción, este libro es para ti.

## Características del libro

**Primera: aprendizaje comparativo con MySQL.** Aprovecha tu experiencia previa con MySQL como referencia y señala las semejanzas y diferencias en sintaxis SQL, configuración y mecanismos de operación, para que los ingenieros con base de datos se pongan al día con PostgreSQL rápidamente.

**Segunda: impulsado por un marco de decisión.** Cada punto técnico ofrece el criterio de juicio «cuándo usarlo / por qué», y te enseña a decidir en lugar de memorizar prácticas recomendadas.

**Tercera: dos grandes proyectos prácticos de nivel de producción.** El sistema de negocio de inspección (modelos de datos, particionado de tablas y planificación de capacidad, separación de lectura y escritura y pruebas de carga de alta disponibilidad) y la plataforma de identidad (aislamiento multiinquilino, niveles de recuperación ante desastres y replicación de tokens entre centros, pruebas de carga de extremo a extremo y simulacros de fallos, inspección automatizada) recorren los volúmenes cuatro y cinco.

**Cuarta: la conciencia del riesgo en producción recorre todo el libro.** Las operaciones de alto riesgo que implican ALTER SYSTEM, conmutación de Patroni y copia de seguridad y recuperación llevan avisos de riesgo, recogidos en el SOP de operaciones y la inspección automatizada.

## Repositorios de ejemplo

| Repositorio | Descripción |
| :--- | :--- |
| [lab-management-system-springboot](https://github.com/zcqiand/lab-management-system-springboot) @ v0.1.47-20260926 | Un sistema de negocio de inspección basado en Java 21 / Spring Boot 3.4.1 / PostgreSQL 18; es el soporte de negocio del proyecto práctico de bases de datos del volumen cuatro (modelos de datos, particionado, consistencia de la cadena de informes y pruebas de carga de alta disponibilidad) |
| [saas-identity-platform-springboot](https://github.com/zcqiand/saas-identity-platform-springboot) @ v0.2.34-20260926 | Una plataforma de identidad SaaS multiinquilino y multiaplicación basada en Java 21 / Spring Boot 3.4.0 / PostgreSQL 18; es el soporte de negocio del proyecto práctico de arquitectura de alta disponibilidad del volumen cinco (niveles de recuperación ante desastres, replicación de tokens y simulacros de fallos) |

> Los repositorios de ejemplo que lo acompañan son proyectos independientes y ejecutables, con etiquetas congeladas, pruebas completas y CI: clona y ejecuta.

## Sobre los listados de código

Todos los listados de código del libro están recopilados en este directorio y corresponden a los bloques de título «代码清单 N-M» (Listado N-M) del manuscrito.

### Entorno de ejecución

```bash
# Requisitos: PostgreSQL 18 (levanta una instancia con un solo comando de Docker, o instálalo con apt en Ubuntu 24.04 LTS siguiendo el capítulo 1)
docker run --name pg18-book -e POSTGRES_PASSWORD=pg123456 -p 5432:5432 -d postgres:18
psql -h localhost -U postgres -c "SELECT version();"
# Ejecutar un solo listado SQL: ejecuta el archivo de listado directamente con psql -f
psql -h localhost -U postgres -f "src/代码清单1-4_ 创建techtrade库与基础表.sql"
# Nota: algunos listados SQL dependen de tablas creadas anteriormente en el libro; ejecútalos en el orden de los capítulos
# Los listados de tipo bash (instalación, copia de seguridad y recuperación, Patroni, monitorización) deben verificarse paso a paso en un entorno de pruebas siguiendo los pasos del libro antes de llevarlos a producción
```

### Estructura de directorios

```
src/
├── 代码清单1-* … 代码清单42-*   # Capítulos 1-42, 476 archivos de listado en total (nomenclatura 「代码清单N-M_ 描述.扩展名」, es decir, ListingN-M_description.ext)
└── extracted_code_manifest.json   # Índice de todos los listados (title/lang/chapter_file/line/extracted_file/source)
```
