USE FashionRetailCustomers;
GO

-- 1. Top 10 highest-spending customers

WITH RFM AS
(
    SELECT
        CustomerID,
        DATEDIFF(DAY, MAX(InvoiceDate), '2011-12-09') AS Recency,
        COUNT(DISTINCT InvoiceNo) AS Frequency,
        SUM(Quantity * UnitPrice) AS Monetary
    FROM dbo.[RetailTransactions.]
    WHERE InvoiceNo NOT LIKE 'C%'
    GROUP BY CustomerID
)

SELECT TOP 10
    CustomerID,
    Recency,
    Frequency,
    Monetary
FROM RFM
ORDER BY Monetary DESC;


-- 2. Top 10 most frequently purchasing customers

WITH RFM AS
(
    SELECT
        CustomerID,
        DATEDIFF(DAY, MAX(InvoiceDate), '2011-12-09') AS Recency,
        COUNT(DISTINCT InvoiceNo) AS Frequency,
        SUM(Quantity * UnitPrice) AS Monetary
    FROM dbo.[RetailTransactions.]
    WHERE InvoiceNo NOT LIKE 'C%'
    GROUP BY CustomerID
)

SELECT TOP 10
    CustomerID,
    Recency,
    Frequency,
    Monetary
FROM RFM
ORDER BY Frequency DESC;
