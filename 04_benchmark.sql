-- Benchmark checklist / helper commands.
-- Execute query file before and after index creation using the same data,
-- same parameter values, and comparable cache conditions.
SET STATISTICS IO ON;
SET STATISTICS TIME ON;
-- Also enable Actual Execution Plan in SSMS (Ctrl+M) before running workload.

-- Optional: capture plan cache details for a query after it runs.
-- This is a broad diagnostic; inspect and filter carefully in a test environment.
SELECT TOP (20)
    qs.execution_count,
    qs.total_logical_reads,
    qs.total_worker_time,
    qs.total_elapsed_time,
    SUBSTRING(st.text, (qs.statement_start_offset/2)+1,
        ((CASE qs.statement_end_offset WHEN -1 THEN DATALENGTH(st.text)
          ELSE qs.statement_end_offset END - qs.statement_start_offset)/2)+1) AS query_text
FROM sys.dm_exec_query_stats AS qs
CROSS APPLY sys.dm_exec_sql_text(qs.sql_handle) AS st
ORDER BY qs.total_logical_reads DESC;

SET STATISTICS IO OFF;
SET STATISTICS TIME OFF;

-- Record results in REPORT_TEMPLATE.md.
-- Compare logical reads, CPU/elapsed time, plan operators, and index usage.
