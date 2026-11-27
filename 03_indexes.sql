-- Example indexes. Review/adjust based on measured plans and actual workload.
-- Date dimension supports date range lookups and includes the date key.
CREATE INDEX IX_DimDate_CalendarDate
ON dbo.DimDate(CalendarDate)
INCLUDE (DateKey, [Year], [Month]);

-- Fact table indexes tailored to common date and region/product access paths.
CREATE INDEX IX_FactSales_DateKey_RegionKey
ON dbo.FactSales(DateKey, RegionKey)
INCLUDE (ProductKey, Quantity, UnitPrice, SalesAmount);

CREATE INDEX IX_FactSales_RegionKey_DateKey
ON dbo.FactSales(RegionKey, DateKey)
INCLUDE (ProductKey, Quantity, UnitPrice, SalesAmount);

CREATE INDEX IX_FactSales_ProductKey_DateKey
ON dbo.FactSales(ProductKey, DateKey)
INCLUDE (RegionKey, Quantity, UnitPrice, SalesAmount);

-- Product category lookup/grouping support
CREATE INDEX IX_DimProduct_Category
ON dbo.DimProduct(Category)
INCLUDE (ProductKey, ProductName);
