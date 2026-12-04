-- Supply Chain Delivery Performance Analysis: SQL Query File
-- Database: SQLite | Tables: orders, customers, order_items
-- Run this file after opening Supply_Chain_SQL_Database.db in SQLite.
-- INNER JOIN: Q8 and Q10 | LEFT JOIN: Q9

-- Q1: Count total order-item records
SELECT COUNT(*) AS total_order_items FROM order_items;

-- Q2: Count distinct orders and customers
SELECT COUNT(DISTINCT order_id) AS total_orders,
       COUNT(DISTINCT customer_id) AS total_customers
FROM order_items;

-- Q3: Average actual and scheduled shipping days by shipping mode
SELECT shipping_mode,
       ROUND(AVG(days_for_shipping_real), 2) AS avg_actual_days,
       ROUND(AVG(days_for_shipment_scheduled), 2) AS avg_scheduled_days,
       COUNT(*) AS order_items
FROM order_items
GROUP BY shipping_mode
ORDER BY avg_actual_days;

-- Q4: Delivery status distribution
SELECT delivery_status, COUNT(*) AS order_items,
       ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM order_items), 2) AS percentage
FROM order_items
GROUP BY delivery_status
ORDER BY order_items DESC;

-- Q5: Top 10 product categories by sales
SELECT category_name, ROUND(SUM(sales), 2) AS total_sales,
       COUNT(*) AS order_items
FROM order_items
GROUP BY category_name
ORDER BY total_sales DESC
LIMIT 10;

-- Q6: Average discount and sales by market
SELECT market, ROUND(AVG(order_item_discount), 2) AS avg_discount,
       ROUND(SUM(sales), 2) AS total_sales
FROM order_items
GROUP BY market
ORDER BY total_sales DESC;

-- Q7: Orders with actual shipping taking longer than scheduled
SELECT order_id, order_item_id, shipping_mode,
       days_for_shipping_real, days_for_shipment_scheduled,
       days_for_shipping_real - days_for_shipment_scheduled AS delay_days
FROM order_items
WHERE days_for_shipping_real > days_for_shipment_scheduled
ORDER BY delay_days DESC
LIMIT 20;

-- Q8: Average shipping time by region using INNER JOIN
SELECT o.order_region,
       ROUND(AVG(i.days_for_shipping_real), 2) AS avg_actual_shipping_days,
       COUNT(*) AS order_items
FROM orders AS o
INNER JOIN order_items AS i ON o.order_id = i.order_id
GROUP BY o.order_region
ORDER BY avg_actual_shipping_days DESC;

-- Q9: Customer segment sales using LEFT JOIN
SELECT c.customer_segment,
       COUNT(DISTINCT c.customer_id) AS customers,
       ROUND(SUM(i.sales), 2) AS total_sales
FROM customers AS c
LEFT JOIN order_items AS i ON c.customer_id = i.customer_id
GROUP BY c.customer_segment
ORDER BY total_sales DESC;

-- Q10: Top 10 customers by total sales
SELECT c.customer_id,
       c.customer_fname || ' ' || c.customer_lname AS customer_name,
       ROUND(SUM(i.sales), 2) AS total_sales
FROM customers AS c
INNER JOIN order_items AS i ON c.customer_id = i.customer_id
GROUP BY c.customer_id, customer_name
ORDER BY total_sales DESC
LIMIT 10;

-- Q11: Monthly order-item volume and average actual shipping days
SELECT substr(order_date, 1, 7) AS order_month,
       COUNT(*) AS order_items,
       ROUND(AVG(days_for_shipping_real), 2) AS avg_actual_shipping_days
FROM order_items
GROUP BY substr(order_date, 1, 7)
ORDER BY order_month;

-- Q12: Late delivery risk by shipping mode
SELECT shipping_mode,
       SUM(CASE WHEN late_delivery_risk = 1 THEN 1 ELSE 0 END) AS high_risk_items,
       COUNT(*) AS total_items,
       ROUND(100.0 * SUM(CASE WHEN late_delivery_risk = 1 THEN 1 ELSE 0 END)
             / COUNT(*), 2) AS high_risk_percentage
FROM order_items
GROUP BY shipping_mode
ORDER BY high_risk_percentage DESC;

