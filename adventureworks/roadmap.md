# 🗺️ AdventureWorks Project Roadmap

**Target date: 26 May 2027**  
**Weekly commitment: 3 hours**  
**Scope: focused MVP**

| Phase | Weeks | Main tasks | Deliverables |
|---|---:|---|---|
| 1. Database exploration | 1–3 | Load sample data, inspect schema, relationships, keys, and important entities | Schema documentation, ERD |
| 2. SQL analysis | 4–6 | Joins, CTEs, window functions, sales/customer/product analysis, KPIs | Query collection, business analysis |
| 3. MySQL migration | 7–9 | Map data types, adapt schema and syntax, migrate and validate | MySQL database, migration notes, validation report |
| 4. Data engineering & ETL | 10–13 | Python database access, cleaning, repeatable ETL, quality checks, logging | ETL scripts, quality checks |
| 5. Superset dashboards | 14–16 | Connect MySQL, define datasets and KPIs, build dashboards | Interactive dashboards |
| 6. Direct AI integration | 17–20 | FastAPI, LLM API, schema context, SQL validation, read-only execution | Working AI analytics prototype |
| 7. MCP integration | 21–23 | Learn MCP, build server, expose selected safe tools, test client integration | Basic MCP server and tool documentation |
| 8. Deployment & security | 24–26 | Docker, environment configuration, secrets handling, logs, demo | Runnable MVP and documentation |

## Weekly working pattern

Suggested use of the 3 hours:
- 1 hour: learn the concepts needed for the current phase.
- 1 hour: implement and experiment.
- 1 hour: continue the project, test, and document.

## Scope control

The total available time is approximately 78 hours. To keep the deadline realistic:
- Build one clear deliverable per phase.
- Prefer a small number of well-tested features over a broad feature list.
- Keep the user interface simple.
- Treat production-grade hosting, advanced authentication, complex orchestration, and extensive monitoring as future enhancements unless time allows.
- Keep the MCP phase, but implement a small, demonstrable server.

## Milestone checklist

- [ ] Database exploration complete
- [ ] SQL analysis complete
- [ ] MySQL migration and validation complete
- [ ] ETL pipeline and data-quality checks complete
- [ ] Superset dashboards complete
- [ ] Direct AI integration complete
- [ ] MCP prototype complete
- [ ] MVP packaged and documented
