# Reporting Warehouse Indexing Strategy (SkillPilots Task)

This sample project demonstrates index planning for reporting/warehouse queries, index creation, and a repeatable benchmark process in Microsoft SQL Server / SSMS.

## Files
- `sql/01_sample_schema.sql` — sample fact and dimension schema.
- `sql/02_reporting_queries.sql` — example reporting workload.
- `sql/03_indexes.sql` — indexes proposed for the workload.
- `sql/04_benchmark.sql` — commands and query patterns for collecting baseline/after measurements.
- `REPORT_TEMPLATE.md` — concise findings report template.

## Suggested workflow in SSMS
1. Create/select a test database (do not run benchmark scripts on production).
2. Run `01_sample_schema.sql` to create the sample schema and tables.
3. Load representative sample data. The scripts intentionally do not fabricate a large data set.
4. Run `02_reporting_queries.sql` before indexes. In SSMS, enable **Include Actual Execution Plan** (Ctrl+M). Use `SET STATISTICS IO ON` and `SET STATISTICS TIME ON`; record results.
5. Run `03_indexes.sql`.
6. Run the same queries again with the same data and settings. Compare logical reads, elapsed/CPU time, and execution plans.
7. Fill out `REPORT_TEMPLATE.md` with observed values. Do not claim performance gains until measured.

## Assumed workload
Common reporting filters/groupings include date range, product, region, customer and sales totals. The example is illustrative and must be adjusted to actual queries and cardinalities.

## Important
Indexes increase storage and can slow inserts/updates/deletes. Validate with realistic data, query plans, and maintenance needs. The sample schema is not a production schema.
