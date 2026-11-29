# Build Log — 2026-11-29

## 🚀 Track

AdventureWorks AI-Powered Analytics Platform

## 🎯 Phase

Phase number and name: Phase 1 [Database exploration]

## 📚 What I learned

- The difference between an Operational Database and an
  OLTP (Online Transaction Processing) Database.
- The difference between OLTP and OLAP (Online Analytical Processing).
- The purpose of a Data Warehouse and how it differs from an Operational Database.
- How SQL Server organizes databases using schemas and tables.
- How to explore database metadata using system catalog views:
  - `sys.schemas`
  - `sys.tables`
  - `sys.foreign_keys`
  - `sys.foreign_key_columns`
  - `INFORMATION_SCHEMA.COLUMNS`
- How to use `INNER JOIN`, `LEFT JOIN` to combine related tables.
- The difference between `DISTINCT` and duplicate values in query results.
- One-to-Many relationships between tables.
- The role of PKs and FKs.
- How a Composite FK works.
- The difference between `COUNT(*)` and `COUNT(DISTINCT ...)` when analyzing joined data.
- The concept of Grain and why it matters in Data Warehouse design.

## 🛠️ What I built

- **Environment Setup**
  - Configured SQL Server 2022 Developer Edition and SSMS 20.1.
- **Source Database Identification**
  - Selected `AdventureWorks2012` as the source OLTP database.
- **Database Inspection**
  - Inspected the database structure and metadata.
- **Database Structure Exploration**
  1. Listed all available schemas.
  2. Counted tables.
  3. Listed all tables.
  4. Explored table distribution across schemas.
  5. Created an initial table map.
  6. Inspected table names.
  7. Explored tables within the `Sales` schema.
  8. Grouped Sales tables by business function.
  9. Inspected columns and data types in `SalesOrderHeader` and `SalesOrderDetail`.
  10. Identified foreign key relationships in the Sales domain.
  11. Identified the One-to-Many relationship between `SalesOrderHeader` and `SalesOrderDetail`.
  12. Investigated the Composite Foreign Key connecting `SalesOrderDetail` to `SpecialOfferProduct`.

## 🧪 Tests / Validation

- Verified SQL Server 2022 Developer Edition environment.
- Successfully queried database schemas and table metadata.
- Verified the structure and column data types of `SalesOrderHeader` and `SalesOrderDetail`.
- Retrieved foreign key relationships from SQL Server system catalog views.
- Confirmed the One-to-Many relationship between `SalesOrderHeader` and `SalesOrderDetail`.
- Identified a Composite Foreign Key relationship between `SalesOrderDetail` and `SpecialOfferProduct`.

## 🚧 Blockers

- No technical blockers at this stage.
- Database exploration is still in progress.
- Remaining schemas and their relationships have not been fully explored.

## 📌 Decisions

- Follow a fundamentals-first approach.
- Build a separate Data Warehouse instead of connecting BI dashboards directly
  to the OLTP database.
- Complete source database exploration before starting Data Warehouse design.
- Prefer free and open-source tools whenever possible.

## ➡️ Next Actions

- [ ] Explore tables in the remaining schemas.
- [ ] Inspect Primary Keys and Foreign Keys.
- [ ] Explore relationships between Sales tables and tables in other schemas.
