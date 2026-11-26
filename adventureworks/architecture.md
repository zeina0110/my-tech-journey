# 🏗️ Architecture Notes

## Intended high-level flow

```text
                 ┌──────────────────────┐
                 │      User            │
                 │ Natural-language Qs  │
                 └──────────┬───────────┘
                            │
                            ▼
                 ┌──────────────────────┐
                 │ Web UI / Client      │
                 └──────────┬───────────┘
                            │
                            ▼
                 ┌──────────────────────┐
                 │ FastAPI Backend      │
                 │ Auth + validation   │
                 └───────┬──────────────┘
                         │
              ┌──────────┴───────────┐
              ▼                      ▼
     ┌────────────────┐     ┌────────────────┐
     │ LLM API        │     │ SQL safety     │
     │ Interpretation│────▶│ validation     │
     └────────────────┘     └───────┬────────┘
                                    │ read-only
                                    ▼
                           ┌────────────────┐
                           │ MySQL          │
                           │ Analytics DB   │
                           └────────────────┘

     ┌────────────────┐
     │ Apache Superset│──────────────▶ MySQL
     │ BI dashboards  │
     └────────────────┘

     MCP server will later expose a controlled set of tools
     for supported AI clients to use.
```

## Design principles

- The browser must never connect directly to the database.
- Database credentials belong on the backend and must not be committed.
- AI-generated SQL is untrusted input and must be validated.
- Use a dedicated read-only database account for analytics.
- Apply query limits and timeouts.
- Prefer allowlisted tables/views and narrowly scoped tools.
- Log tool use and failures without exposing secrets or sensitive data.

## Architecture decisions log

| Date | Decision | Reason | Status |
|---|---|---|---|
| 2026-11-26 | Use AdventureWorks sample data | Public learning dataset | Planned |
| 2026-11-26 | Start with direct LLM API integration, then add MCP | Understand the underlying API/backend flow before adding MCP | Planned |
| 2026-11-26 | Keep the first release as an MVP | Fit the available weekly time | Planned |

## Open questions

- Which AdventureWorks edition will be used?
- What are the machine's OS and RAM?
- Is SQL Server available locally, or will a lighter setup be needed?
- Is MySQL and Superset already installed?
- Which LLM provider/API will be used?
