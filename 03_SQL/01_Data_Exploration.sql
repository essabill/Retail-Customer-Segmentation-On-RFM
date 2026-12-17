USE FashionRetailCustomers;
GO

--1. Check total transaction records
SELECT COUNT(*) AS TotalTransactions
FROM dbo.[RetailTransactions.];

--2 Count Unique customers
COUNT(Distinct CustomerID) AS UniqueCustomers
FROM dbo.[RetailTransactions.];

--3 Check dataset range
SELECT
      MIN(InvoiceDate) AS FirstPurchaseDate,
      MAX(InvoiceDate) AS LastPurchaseDate
      FROM dbo.[RetailTransactions.];

--4 Inspect the table structure
SELECT
COLUMN_NAME,
DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'RetailTransactions'
ORDER BY ORDINAL_POSITION;