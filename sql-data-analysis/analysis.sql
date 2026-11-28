-- Display the first 10 rows of the dataset

SELECT * 
FROM sales
LIMIT 10;

-- Count the total number of rows

SELECT COUNT(*) AS total_rows
FROM sales;


-- KPI 1: Total Revenue
-- Data quality assessment

SELECT
MIN (Quantity) AS min_quantity,
MAX (Quantity) AS max_quantity,
MIN(UnitPrice) AS min_price,
MAX(UnitPrice) AS max_price
FROM sales;

-- Investigate negative quantities

SELECT *
FROM sales
WHERE Quantity < 0
ORDER BY Quantity ASC
LIMIT 10;

-- Investigate the largest purchase and cancellation

SELECT *
FROM sales
WHERE Quantity = 80995
   OR Quantity = -80995
ORDER BY InvoiceDate ASC;

-- Investigate negative unit prices

SELECT *
FROM sales
WHERE UnitPrice < 0
ORDER BY UnitPrice ASC;

-- Count transactions with zero unit price

SELECT COUNT(*) AS zero_price_count
FROM sales
WHERE UnitPrice = 0;

-- Investigate zero prices with positive quantities

SELECT *
FROM sales
WHERE UnitPrice = 0
    AND Quantity < 0
LIMIT 20;

-- Investigate zero prices with positive quantities

SELECT *
FROM sales
WHERE UnitPrice = 0
    AND Quantity > 0
LIMIT 20;


-- Analyse zero-price transactions by customer identification

SELECT
    COUNT(*) AS total_records,
    COUNT(CustomerID) AS identified_customers,
    COUNT(*) - COUNT(CustomerID) AS missing_customers
FROM sales
WHERE UnitPrice = 0;

-- Count missing values in each column

SELECT
    COUNT(*) - COUNT(InvoiceNo) AS missing_invoice,
    COUNT(*) - COUNT(StockCode) AS missing_stockcode,
    COUNT(*) - COUNT(Description) AS missing_description,
    COUNT(*) - COUNT(Quantity) AS missing_quantity,
    COUNT(*) - COUNT(InvoiceDate) AS missing_date,
    COUNT(*) - COUNT(UnitPrice) AS missing_price,
    COUNT(*) - COUNT(CustomerID) AS missing_customer,
    COUNT(*) - COUNT(Country) AS missing_country
FROM sales;

-- Investigate paid sales with missing CustomerID

SELECT
    COUNT(*) AS total_records,
    SUM(Quantity * UnitPrice) AS sales_value
FROM sales
WHERE CustomerID IS NULL
    AND Quantity > 0
    AND UnitPrice > 0;



  -- Create a preliminary cleaned sales view

CREATE VIEW sales_clean AS

SELECT *
FROM sales
WHERE UnitPrice > 0
    AND (
        (Quantity > 0 AND InvoiceNo NOT LIKE 'C%')
        OR
        (Quantity < 0 AND InvoiceNo LIKE 'C%')
    );




SELECT * 
FROM sales_clean
LIMIT 10;

-- Count remaining transaction rows

SELECT COUNT(*) AS clean_records
FROM sales_clean;

SELECT COUNT(*) AS original_records
FROM sales;



-- Assess duplicate records in the cleaned view

SELECT
    COUNT(*) AS total_records,
    (
        SELECT COUNT(*)
        FROM (SELECT DISTINCT * FROM sales_clean)
    ) AS unique_records
FROM sales_clean;



-- Identify identical transaction records

SELECT *,
    COUNT(*) AS occurrences
FROM sales_clean
GROUP BY
    InvoiceNo,
    StockCode,
    Description,
    Quantity,
    InvoiceDate,
    UnitPrice,
    CustomerID,
    Country
HAVING COUNT(*) > 1
ORDER BY occurrences DESC
LIMIT 20;

SELECT
    ROUND(SUM(Quantity * UnitPrice), 2) AS net_revenue
FROM sales_clean;

SELECT
    ROUND(SUM(Quantity * UnitPrice), 2) AS net_revenue
FROM (
    SELECT DISTINCT *
    FROM sales_clean
);


-- Identify unusual stock codes

SELECT
    StockCode,
    Description,
    COUNT(*) AS total_records,
    ROUND(SUM(Quantity * UnitPrice), 2) AS net_value
FROM sales_clean
WHERE StockCode NOT GLOB '[0-9]*'
GROUP BY StockCode, Description
ORDER BY net_value DESC;

-- Investigate manual transactions

SELECT *
FROM sales_clean
WHERE StockCode IN ('M', 'm')
ORDER BY ABS(Quantity * UnitPrice) DESC
LIMIT 20;

-- Classify transactions by business purpose

CREATE VIEW sales_classified AS

SELECT *,
    CASE
        WHEN UPPER(StockCode) IN ('DOT', 'POST', 'C2')
            THEN 'Shipping'
        WHEN UPPER(StockCode) = 'B'
            THEN 'Bad Debt'
        WHEN UPPER(StockCode) LIKE 'GIFT_%'
            THEN 'Gift Voucher'
        WHEN UPPER(StockCode) = 'M'
            THEN 'Manual Adjustment'
        WHEN UPPER(StockCode) = 'D'
            THEN 'Discount'
        WHEN UPPER(StockCode) = 'S'
            THEN 'Samples'
        WHEN UPPER(StockCode) IN (
            'BANK CHARGES', 'CRUK', 'AMAZONFEE'
        )
            THEN 'Fees and Commission'
        ELSE 'Merchandise'
    END AS transaction_type
FROM sales_clean;



SELECT
    transaction_type,
    COUNT(*) AS total_records,
    ROUND(SUM(Quantity * UnitPrice), 2) AS net_value
FROM sales_classified
GROUP BY transaction_type
ORDER BY net_value DESC;

-- =========================================
-- KPI 1: NET MERCHANDISE REVENUE
-- =========================================

-- Calculate merchandise revenue after
-- cancellations and discounts.
-- Shipping charges are reported separately.

SELECT
    ROUND(SUM(Quantity * UnitPrice), 2) AS net_revenue
FROM sales_classified
WHERE transaction_type IN (
    'Merchandise',
    'Discount'
);

-- KPI 2: Monthly net merchandise revenue

SELECT
    STRFTIME('%Y-%m', InvoiceDate) AS month,
    ROUND(SUM(Quantity * UnitPrice), 2) AS monthly_revenue
FROM sales_classified
WHERE transaction_type IN ('Merchandise', 'Discount')
GROUP BY month
ORDER BY month ASC;

-- Create a monthly revenue view

CREATE VIEW monthly_sales AS

SELECT
    STRFTIME('%Y-%m', InvoiceDate) AS month,
    ROUND(SUM(Quantity * UnitPrice), 2) AS monthly_revenue
FROM sales_classified
WHERE transaction_type IN ('Merchandise', 'Discount')
GROUP BY month;


SELECT month,
monthly_revenue,
LAG(monthly_revenue) OVER (
ORDER BY(month)
) AS previous_revenue
FROM monthly_sales
ORDER BY month;

-- Calculate month-over-month revenue growth

WITH revenue_comparison AS (
    SELECT
        month,
        monthly_revenue,
        LAG(monthly_revenue) OVER (
            ORDER BY month
        ) AS previous_revenue
    FROM monthly_sales
)

SELECT
    month,
    monthly_revenue,
    previous_revenue,
    ROUND(
        (monthly_revenue - previous_revenue)
        / previous_revenue * 100, 2
    ) AS revenue_growth_pct
FROM revenue_comparison
WHERE month < '2011-12'
ORDER BY month ASC;