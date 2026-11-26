# 🚀 AdventureWorks AI-Powered Analytics Platform

A practical end-to-end project combining data analysis, data engineering, business intelligence, backend development, and AI integration.

## Project vision

Build an analytics platform using Microsoft's AdventureWorks sample data. The platform will support traditional BI dashboards and a natural-language interface that can answer questions using validated, read-only database queries.

## Target

- **Start:** 26 November 2026
- **Target completion:** 26 May 2027
- **Duration:** approximately 6 months
- **Weekly commitment:** 3 hours
- **Available project time:** approximately 78 hours

The timeline is ambitious at this weekly commitment. The goal is a focused, working MVP—not a large production platform. Scope can be reduced where necessary without abandoning the core learning goals, including a small MCP integration.

## Planned technology

| Area | Planned technology |
|---|---|
| Sample data | Microsoft AdventureWorks |
| Source database | SQL Server |
| Target database | MySQL |
| Query language | SQL |
| Data engineering | Python |
| BI and dashboards | Apache Superset |
| Backend | Python / FastAPI |
| AI integration | LLM API |
| Tool interoperability | MCP |
| Packaging | Docker |
| Version control | Git / GitHub |

Tool choices may be adjusted to fit the available machine and setup constraints.

## Project phases

| Phase | Weeks | Deliverable |
|---|---:|---|
| 1. Database exploration | 1–3 | Schema notes and ERD |
| 2. SQL analysis | 4–6 | Documented analytical queries and KPIs |
| 3. Migration to MySQL | 7–9 | Migrated database and validation report |
| 4. Data engineering & ETL | 10–13 | Repeatable Python pipeline and quality checks |
| 5. Superset dashboards | 14–16 | Interactive BI dashboards |
| 6. Direct AI integration | 17–20 | Backend and safe natural-language analytics |
| 7. MCP integration | 21–23 | Small MCP server and tools |
| 8. Deployment & security | 24–26 | Runnable MVP, documentation, and demo |

## Safety principles

- Use public sample data for learning and demos.
- Never commit API keys, passwords, credentials, or private data.
- Use read-only database access for AI-driven queries.
- Validate and constrain SQL before execution.
- Do not send real customer or confidential company data to unapproved AI services.
- Keep database access on the backend, not in the browser.

## Definition of done

The MVP should demonstrate:
1. Understanding and documentation of the source schema.
2. A set of correct analytical SQL queries.
3. A validated MySQL copy, if migration remains in scope.
4. A repeatable ETL/data-quality workflow.
5. Useful Superset dashboards.
6. A backend connected to an LLM API.
7. Safe natural-language querying with read-only controls.
8. A basic MCP server exposing selected project tools.
9. Clear setup instructions and a working demo.

## Related files

- [Detailed roadmap](./roadmap.md)
- [Architecture notes](./architecture.md)
- [Progress tracker](./progress.md)
- [Daily build log template](./daily-logs/TEMPLATE.md)
