USE FashionRetailCustomers;
GO

-- Step 1: Calculate customer RFM metrics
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
),

-- Step 2: Calculate RFM scores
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
),

-- Step 3: Assign customer segments
Customer_Segments AS
(
    SELECT
        *,
        CASE
            WHEN R_Score >= 4 AND F_Score >= 4 AND M_Score >= 4
                THEN 'Champions'
            WHEN R_Score >= 3 AND F_Score >= 4
                THEN 'Loyal Customers'
            WHEN R_Score >= 4 AND F_Score <= 2
                THEN 'Potential Loyalists'
            WHEN R_Score <= 2 AND F_Score >= 3
                THEN 'At Risk'
            WHEN R_Score <= 2 AND F_Score <= 2
                THEN 'Lost Customers'
            ELSE 'Regular Customers'
        END AS CustomerSegment
    FROM RFM_Scores
)

-- Step 4: Count customers by segment
SELECT
    CustomerSegment,
    COUNT(*) AS NumberOfCustomers,
    CAST(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER ()
        AS DECIMAL(5,2)
    ) AS CustomerPercentage
FROM Customer_Segments
GROUP BY CustomerSegment
ORDER BY NumberOfCustomers DESC;