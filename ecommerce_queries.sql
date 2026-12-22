CREATE DATABASE IF NOT EXISTS ecommerce_db;
USE ecommerce_db;

-- 1. Customer Retention & Average Orders (Using CTE)
WITH cust_orders AS (
    SELECT Customer_ID, COUNT(Order_ID) AS total_orders
    FROM ecommerce_cleaned
    GROUP BY Customer_ID
)
SELECT 
    COUNT(Customer_ID) AS unique_customers,
    SUM(CASE WHEN total_orders > 1 THEN 1 ELSE 0 END) AS repeat_customers,
    ROUND(SUM(CASE WHEN total_orders > 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(Customer_ID), 2) AS retention_rate_pct,
    ROUND(AVG(total_orders), 2) AS avg_orders_per_cust
FROM cust_orders;

-- 2. Top 5 High-Value Buyers
SELECT Customer_ID, Customer_Name, SUM(Sales) AS total_spent
FROM ecommerce_cleaned
GROUP BY Customer_ID, Customer_Name
ORDER BY total_spent DESC
LIMIT 5;

-- 3. Seasonal Demand (Monthly Revenue Trend)
SELECT Month, SUM(Sales) AS monthly_revenue
FROM ecommerce_cleaned
GROUP BY Month
ORDER BY monthly_revenue DESC;

-- 4. Category Revenue Contribution (%)
SELECT 
    Category, 
    SUM(Sales) AS category_sales,
    ROUND(SUM(Sales) * 100.0 / (SELECT SUM(Sales) FROM ecommerce_cleaned), 2) AS share_pct
FROM ecommerce_cleaned
GROUP BY Category
ORDER BY category_sales DESC;