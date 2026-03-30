-- =============================================
-- E-Commerce Revenue Optimization Queries
-- =============================================

-- 1. Monthly Revenue Trend
SELECT 
    SUBSTR(InvoiceDate, 1, 7) as month,
    ROUND(SUM(Revenue), 2) as monthly_revenue,
    COUNT(DISTINCT Invoice) as order_count,
    COUNT(DISTINCT "Customer ID") as unique_customers
FROM orders
GROUP BY month
ORDER BY month;

-- 2. Top 10 Products by Revenue
SELECT 
    Description,
    ROUND(SUM(Revenue), 2) as total_revenue,
    SUM(Quantity) as total_quantity
FROM orders
GROUP BY Description
ORDER BY total_revenue DESC
LIMIT 10;

-- 3. Revenue by Country
SELECT 
    Country,
    ROUND(SUM(Revenue), 2) as total_revenue,
    COUNT(DISTINCT "Customer ID") as customer_count,
    ROUND(SUM(Revenue) / COUNT(DISTINCT "Customer ID"), 2) as revenue_per_customer
FROM orders
GROUP BY Country
ORDER BY total_revenue DESC
LIMIT 10;

-- 4. Average Order Value (AOV)
SELECT 
    SUBSTR(InvoiceDate, 1, 7) as month,
    ROUND(SUM(Revenue) / COUNT(DISTINCT Invoice), 2) as aov
FROM orders
GROUP BY month
ORDER BY month;

-- 5. Orders per Customer
SELECT 
    SUBSTR(InvoiceDate, 1, 7) as month,
    COUNT(DISTINCT "Customer ID") as total_customers,
    COUNT(DISTINCT Invoice) as total_orders,
    ROUND(CAST(COUNT(DISTINCT Invoice) AS FLOAT) / 
          COUNT(DISTINCT "Customer ID"), 2) as orders_per_customer
FROM orders
GROUP BY month
ORDER BY month;
