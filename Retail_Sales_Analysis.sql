
-- ==========================================
-- RETAIL SALES ANALYSIS PROJECT
-- Tools: Python, MySQL, Power BI
-- Database: retail_analysis
-- ==========================================

USE retail_analysis;

-- 1. CHECK TOTAL RECORDS
SELECT COUNT(*) AS total_rows
FROM retail_sales;

-- 2. VIEW FIRST 10 RECORDS
SELECT *
FROM retail_sales
LIMIT 10;

-- 3. CHECK TABLE STRUCTURE
DESCRIBE retail_sales;

-- 4. CHECK MISSING CUSTOMER IDs
SELECT
    COUNT(*) AS total_rows,
    SUM(
        CASE
            WHEN NULLIF(TRIM(CustomerID), '') IS NULL
            THEN 1 ELSE 0
        END
    ) AS missing_customer_ids
FROM retail_sales;

-- 5. CHECK INVALID QUANTITY
SELECT COUNT(*) AS invalid_quantity_rows
FROM retail_sales
WHERE Quantity <= 0;

-- 6. CHECK INVALID UNIT PRICE
SELECT COUNT(*) AS invalid_price_rows
FROM retail_sales
WHERE UnitPrice <= 0;

-- 7. OVERALL BUSINESS KPIs
SELECT
    COUNT(DISTINCT InvoiceNo) AS total_orders,
    COUNT(DISTINCT NULLIF(TRIM(CustomerID), '')) AS total_customers,
    COUNT(DISTINCT BINARY StockCode) AS total_products,
    ROUND(SUM(Revenue), 2) AS total_revenue,
    ROUND(
        SUM(Revenue) / COUNT(DISTINCT InvoiceNo), 2
    ) AS average_order_value
FROM retail_sales;

-- 8. MONTHLY SALES TREND
SELECT
    DATE_FORMAT(
        STR_TO_DATE(InvoiceDate, '%Y-%m-%d %H:%i:%s'),
        '%Y-%m'
    ) AS sales_month,
    ROUND(SUM(Revenue), 2) AS monthly_revenue
FROM retail_sales
GROUP BY sales_month
ORDER BY sales_month;

-- 9. TOP 10 PRODUCTS BY REVENUE
SELECT
    StockCode,
    Description,
    ROUND(SUM(Revenue), 2) AS total_revenue
FROM retail_sales
GROUP BY StockCode, Description
ORDER BY total_revenue DESC
LIMIT 10;

-- 10. TOP 10 COUNTRIES BY REVENUE
SELECT
    Country,
    ROUND(SUM(Revenue), 2) AS total_revenue
FROM retail_sales
GROUP BY Country
ORDER BY total_revenue DESC
LIMIT 10;

-- 11. TOP 10 CUSTOMERS BY REVENUE
SELECT
    CustomerID,
    ROUND(SUM(Revenue), 2) AS total_revenue
FROM retail_sales
WHERE NULLIF(TRIM(CustomerID), '') IS NOT NULL
GROUP BY CustomerID
ORDER BY total_revenue DESC
LIMIT 10;

-- 12. TOTAL QUANTITY SOLD
SELECT
    SUM(Quantity) AS total_quantity_sold
FROM retail_sales;

-- 13. COUNTRY-WISE ORDERS
SELECT
    Country,
    COUNT(DISTINCT InvoiceNo) AS total_orders
FROM retail_sales
GROUP BY Country
ORDER BY total_orders DESC
LIMIT 10;

-- 14. MONTHLY ORDER COUNT
SELECT
    DATE_FORMAT(
        STR_TO_DATE(InvoiceDate, '%Y-%m-%d %H:%i:%s'),
        '%Y-%m'
    ) AS sales_month,
    COUNT(DISTINCT InvoiceNo) AS total_orders
FROM retail_sales
GROUP BY sales_month
ORDER BY sales_month;

-- 15. AVERAGE PRODUCT PRICE
SELECT
    ROUND(AVG(UnitPrice), 2) AS average_unit_price
FROM retail_sales;

-- 16. REVENUE BY PRODUCT
SELECT
    Description,
    ROUND(SUM(Revenue), 2) AS total_revenue
FROM retail_sales
GROUP BY Description
ORDER BY total_revenue DESC
LIMIT 20;

-- 17. COUNTRY-WISE AVERAGE ORDER VALUE
SELECT
    Country,
    ROUND(
        SUM(Revenue) / COUNT(DISTINCT InvoiceNo), 2
    ) AS average_order_value
FROM retail_sales
GROUP BY Country
ORDER BY average_order_value DESC;

-- 18. FIRST AND LAST TRANSACTION DATE
SELECT
    MIN(
        STR_TO_DATE(InvoiceDate, '%Y-%m-%d %H:%i:%s')
    ) AS first_transaction,
    MAX(
        STR_TO_DATE(InvoiceDate, '%Y-%m-%d %H:%i:%s')
    ) AS last_transaction
FROM retail_sales;

-- 19. REVENUE BY COUNTRY AND MONTH
SELECT
    Country,
    DATE_FORMAT(
        STR_TO_DATE(InvoiceDate, '%Y-%m-%d %H:%i:%s'),
        '%Y-%m'
    ) AS sales_month,
    ROUND(SUM(Revenue), 2) AS monthly_revenue
FROM retail_sales
GROUP BY Country, sales_month
ORDER BY Country, sales_month;

-- 20. FINAL TOTAL REVENUE CHECK
SELECT
    ROUND(SUM(Revenue), 2) AS final_total_revenue
FROM retail_sales;

-- END OF PROJECT