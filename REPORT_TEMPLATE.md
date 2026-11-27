# Indexing Strategy and Benchmark Findings

## Objective
Design indexes for the reporting workload and evaluate query performance before and after index creation.

## Workload analyzed
- Reporting totals by region over a date range.
- Sales totals grouped by product category.
- Product sales grouped for a selected region and date interval.

## Proposed strategy
- Date dimension index on `CalendarDate` with date keys/year/month included.
- Fact table index paths beginning with date, region, and product keys according to query filters.
- Category index on product dimension to support category access/grouping.

## Benchmark method
In SQL Server Management Studio, run the workload with `STATISTICS IO` and `STATISTICS TIME`, and enable actual execution plans. Use consistent data and conditions for baseline and indexed runs.

## Measurements (fill in observed data)
| Query | Baseline logical reads | After logical reads | Baseline time | After time | Notes |
|---|---|---|---|---|---|
| Region totals | | | | | |
| Category totals | | | | | |
| Region/product period | | | | | |

## Findings
Add only observations supported by the benchmark. Discuss execution-plan changes and trade-offs (storage, writes, maintenance).

## Conclusion
Summarize measured impact and any indexes retained or revised.
