USE FashionRetailCustomers;
GO

-- RFM Analysis: Customer-level metrics

WITH RFM AS
(
SELECT
     CustomerID,

-- Days since the customer's last purchase
DATEDIFF(DAY,MAX(InvoiceDate),'2011-12-09') AS Recency,

-- Number of unique invoices
COUNT(DISTINCT InvoiceNo) AS Frequency,

-- Total net transaction value
SUM(Quantity * UnitPrice) AS Monetary
FROM dbo.[RetailTransactions.]
WHERE InvoiceNo NOT LIKE 'C%'
GROUP BY CustomerID
),

-- Assign scores from 1 to 5
RFM_Scores AS
(
SELECT
      CustomerID,
      Recency,
      Frequency,
      Monetary,

 6 - NTILE(5) OVER (ORDER BY Recency ASC) AS R_Score,
NTILE(5) OVER (ORDER BY Frequency ASC) AS F_Score,
NTILE(5) OVER (ORDER BY Monetary ASC) AS M_Score
FROM RFM
)

-- Display the final RFM results
SELECT *,
CONCAT(R_Score, F_Score, M_Score) AS RFM_Score
FROM RFM_Scores;