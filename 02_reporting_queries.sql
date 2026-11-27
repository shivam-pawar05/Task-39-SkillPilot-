-- Reporting workload: capture baseline before and after indexes.
SET STATISTICS IO ON;
SET STATISTICS TIME ON;

-- Query 1: sales totals by region over date range
SELECT r.RegionName, SUM(f.SalesAmount) AS TotalSales, SUM(f.Quantity) AS Units
FROM dbo.FactSales AS f
JOIN dbo.DimRegion AS r ON r.RegionKey = f.RegionKey
JOIN dbo.DimDate AS d ON d.DateKey = f.DateKey
WHERE d.CalendarDate >= '2025-01-01' AND d.CalendarDate < '2026-01-01'
GROUP BY r.RegionName
ORDER BY TotalSales DESC;

-- Query 2: product category sales summary within date range
SELECT p.Category, SUM(f.SalesAmount) AS TotalSales, COUNT_BIG(*) AS Transactions
FROM dbo.FactSales AS f
JOIN dbo.DimProduct AS p ON p.ProductKey = f.ProductKey
JOIN dbo.DimDate AS d ON d.DateKey = f.DateKey
WHERE d.[Year] = 2025
GROUP BY p.Category
ORDER BY TotalSales DESC;

-- Query 3: product-level sales for a region and date window
SELECT p.ProductName, SUM(f.Quantity) AS UnitsSold, SUM(f.SalesAmount) AS TotalSales
FROM dbo.FactSales AS f
JOIN dbo.DimProduct AS p ON p.ProductKey = f.ProductKey
JOIN dbo.DimDate AS d ON d.DateKey = f.DateKey
WHERE f.RegionKey = 1 AND d.CalendarDate >= '2025-04-01' AND d.CalendarDate < '2025-07-01'
GROUP BY p.ProductName
ORDER BY UnitsSold DESC;

SET STATISTICS IO OFF;
SET STATISTICS TIME OFF;
