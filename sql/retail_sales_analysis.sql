
-- Retail Sales Data Analysis
-- Dataset: Fictional sample retail transactions

-- 1. Overall sales metrics
SELECT
    COUNT(DISTINCT order_id) AS total_transactions,
    SUM(quantity) AS total_units_sold,
    ROUND(SUM(revenue), 2) AS total_revenue,
    ROUND(AVG(revenue), 2) AS average_order_value
FROM sales;

-- 2. Revenue by category
SELECT
    category,
    ROUND(SUM(revenue), 2) AS total_revenue
FROM sales
GROUP BY category
ORDER BY total_revenue DESC;

-- 3. Top 5 products by revenue
SELECT
    product,
    ROUND(SUM(revenue), 2) AS total_revenue
FROM sales
GROUP BY product
ORDER BY total_revenue DESC
LIMIT 5;

-- 4. Monthly revenue trend
SELECT
    SUBSTR(order_date, 1, 7) AS sales_month,
    ROUND(SUM(revenue), 2) AS monthly_revenue
FROM sales
GROUP BY sales_month
ORDER BY sales_month;
