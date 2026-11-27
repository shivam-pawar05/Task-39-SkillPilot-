-- Sample reporting warehouse schema (SQL Server)
-- Run in a dedicated test database.

CREATE TABLE dbo.DimDate (
    DateKey int NOT NULL PRIMARY KEY,
    CalendarDate date NOT NULL,
    [Year] smallint NOT NULL,
    [Month] tinyint NOT NULL,
    MonthName varchar(12) NOT NULL
);

CREATE TABLE dbo.DimProduct (
    ProductKey int IDENTITY(1,1) NOT NULL PRIMARY KEY,
    ProductName nvarchar(150) NOT NULL,
    Category nvarchar(80) NOT NULL
);

CREATE TABLE dbo.DimRegion (
    RegionKey int IDENTITY(1,1) NOT NULL PRIMARY KEY,
    RegionName nvarchar(100) NOT NULL
);

CREATE TABLE dbo.FactSales (
    SalesKey bigint IDENTITY(1,1) NOT NULL PRIMARY KEY,
    DateKey int NOT NULL,
    ProductKey int NOT NULL,
    RegionKey int NOT NULL,
    Quantity int NOT NULL,
    UnitPrice decimal(12,2) NOT NULL,
    SalesAmount AS (Quantity * UnitPrice) PERSISTED,
    CONSTRAINT FK_FactSales_Date FOREIGN KEY(DateKey) REFERENCES dbo.DimDate(DateKey),
    CONSTRAINT FK_FactSales_Product FOREIGN KEY(ProductKey) REFERENCES dbo.DimProduct(ProductKey),
    CONSTRAINT FK_FactSales_Region FOREIGN KEY(RegionKey) REFERENCES dbo.DimRegion(RegionKey)
);
