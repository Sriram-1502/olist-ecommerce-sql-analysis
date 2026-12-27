
-- ============================================================
-- PROJECT: OLIST BRAZILIAN E-COMMERCE DATA ANALYSIS
-- AUTHOR: D. Sai Sriram
-- DATABASE: ecommerce_sql_project
-- TOOL: MYSQL 8.0
-- ============================================================

USE ecommerce_sql_project;


-- ============================================================
-- ANALYSIS 01: ORDER STATUS DISTRIBUTION
-- Business Question: How many orders are in each status?
-- ============================================================

SELECT
    order_status,
    COUNT(*) AS total_orders
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;


-- ============================================================
-- ANALYSIS 02: ORDER STATUS PERCENTAGE
-- Business Question: What percentage of orders belong to each status?
-- ============================================================

SELECT
    order_status,
    COUNT(*) AS total_orders,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM orders),
        2
    ) AS order_percentage
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;


-- ============================================================
-- ANALYSIS 03: MONTHLY ORDER TREND
-- Business Question: How many orders were placed each month?
-- ============================================================

SELECT
    DATE_FORMAT(order_purchase_timestamp, '%Y-%m') AS order_month,
    COUNT(*) AS total_orders
FROM orders
GROUP BY order_month
ORDER BY order_month;


-- ============================================================
-- ANALYSIS 04: TOP 10 CUSTOMERS BY NUMBER OF ORDERS
-- Business Question: Who are the customers placing the most orders?
-- ============================================================

SELECT
    c.customer_unique_id,
    COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_unique_id
ORDER BY total_orders DESC
LIMIT 10;


-- ============================================================
-- ANALYSIS 05: TOP 10 PRODUCT CATEGORIES BY REVENUE
-- Business Question: Which product categories generate the most revenue?
-- ============================================================

SELECT
    COALESCE(
        t.product_category_name_english,
        p.product_category_name
    ) AS category,
    ROUND(SUM(oi.price), 2) AS total_revenue
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
LEFT JOIN product_category_translation t
    ON p.product_category_name = t.product_category_name
JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.order_status = 'delivered'
GROUP BY category
ORDER BY total_revenue DESC
LIMIT 10;


-- ============================================================
-- ANALYSIS 06: PAYMENT METHOD ANALYSIS
-- Business Question: Which payment methods are most commonly used?
-- ============================================================

SELECT
    payment_type,
    COUNT(*) AS total_payments,
    ROUND(SUM(payment_value), 2) AS total_payment_value
FROM order_payments
GROUP BY payment_type
ORDER BY total_payments DESC;


-- ============================================================
-- ANALYSIS 07: REVIEW SCORE DISTRIBUTION
-- Business Question: How do customers rate their purchases?
-- ============================================================

SELECT
    review_score,
    COUNT(*) AS total_reviews
FROM order_reviews
GROUP BY review_score
ORDER BY review_score DESC;


-- ============================================================
-- ANALYSIS 08: AVERAGE CUSTOMER REVIEW SCORE
-- Business Question: What is the overall average customer rating?
-- ============================================================

SELECT
    ROUND(AVG(review_score), 2) AS average_review_score
FROM order_reviews;


-- ============================================================
-- ANALYSIS 09: DELIVERY PERFORMANCE
-- Business Question: How many orders arrived on time or late?
-- ============================================================

SELECT
    CASE
        WHEN order_delivered_customer_date
             <= order_estimated_delivery_date
        THEN 'On Time'
        ELSE 'Late'
    END AS delivery_status,
    COUNT(*) AS total_orders
FROM orders
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL
  AND order_estimated_delivery_date IS NOT NULL
GROUP BY delivery_status;


-- ============================================================
-- ANALYSIS 10: TOP 10 CUSTOMER STATES
-- Business Question: Which states have the most customers?
-- ============================================================

SELECT
    customer_state,
    COUNT(*) AS total_customers
FROM customers
GROUP BY customer_state
ORDER BY total_customers DESC
LIMIT 10;


-- ============================================================
-- ANALYSIS 11: TOP 10 SELLERS BY REVENUE
-- Business Question: Which sellers generate the most revenue?
-- ============================================================

SELECT
    s.seller_id,
    s.seller_state,
    ROUND(SUM(oi.price), 2) AS total_revenue
FROM sellers s
JOIN order_items oi
    ON s.seller_id = oi.seller_id
JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.order_status = 'delivered'
GROUP BY s.seller_id, s.seller_state
ORDER BY total_revenue DESC
LIMIT 10;


-- ============================================================
-- ANALYSIS 12: YEARLY REVENUE
-- Business Question: How does revenue change year by year?
-- ============================================================

SELECT
    YEAR(o.order_purchase_timestamp) AS order_year,
    ROUND(SUM(oi.price), 2) AS total_revenue
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered'
GROUP BY YEAR(o.order_purchase_timestamp)
ORDER BY order_year;


-- ============================================================
-- ANALYSIS 13: AVERAGE ORDER VALUE (AOV)
-- Business Question: What is the average revenue per delivered order?
-- ============================================================

SELECT
    ROUND(SUM(oi.price), 2) AS total_revenue,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(
        SUM(oi.price) / COUNT(DISTINCT o.order_id),
        2
    ) AS average_order_value
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered';


-- ============================================================
-- ANALYSIS 14: MONTHLY REVENUE TREND
-- Business Question: How does revenue change month by month?
-- ============================================================

SELECT
    DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m') AS order_month,
    ROUND(SUM(oi.price), 2) AS total_revenue
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered'
GROUP BY order_month
ORDER BY order_month;


-- ============================================================
-- ANALYSIS 15: TOP 10 MOST PURCHASED PRODUCTS
-- Business Question: Which products are purchased most often?
-- ============================================================

SELECT
    oi.product_id,
    COUNT(*) AS total_sold,
    ROUND(SUM(oi.price), 2) AS total_revenue
FROM order_items oi
JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.order_status = 'delivered'
GROUP BY oi.product_id
ORDER BY total_sold DESC
LIMIT 10;


-- ============================================================
-- ANALYSIS 16: FREIGHT COST BY PRODUCT CATEGORY
-- Business Question: Which categories have the highest shipping costs?
-- ============================================================

SELECT
    COALESCE(
        t.product_category_name_english,
        p.product_category_name
    ) AS category,
    ROUND(AVG(oi.freight_value), 2) AS average_freight,
    ROUND(SUM(oi.freight_value), 2) AS total_freight
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
LEFT JOIN product_category_translation t
    ON p.product_category_name = t.product_category_name
JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.order_status = 'delivered'
GROUP BY category
ORDER BY average_freight DESC
LIMIT 10;


-- ============================================================
-- ANALYSIS 17: AVERAGE DELIVERY TIME
-- Business Question: How many days does delivery take on average?
-- ============================================================

SELECT
    ROUND(
        AVG(
            DATEDIFF(
                order_delivered_customer_date,
                order_purchase_timestamp
            )
        ),
        2
    ) AS average_delivery_days
FROM orders
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL;


-- ============================================================
-- ANALYSIS 18: REPEAT CUSTOMER ANALYSIS
-- Business Question: How many customers placed multiple orders?
-- ============================================================

SELECT
    COUNT(*) AS total_customers,
    SUM(order_count > 1) AS repeat_customers,
    ROUND(
        SUM(order_count > 1) * 100.0 / COUNT(*),
        2
    ) AS repeat_customer_percentage
FROM (
    SELECT
        c.customer_unique_id,
        COUNT(o.order_id) AS order_count
    FROM customers c
    JOIN orders o
        ON c.customer_id = o.customer_id
    GROUP BY c.customer_unique_id
) AS customer_orders;


-- ============================================================
-- ANALYSIS 19: AVERAGE REVIEW SCORE BY CATEGORY
-- Business Question: Which categories receive the highest ratings?
-- ============================================================

SELECT
    COALESCE(
        t.product_category_name_english,
        p.product_category_name
    ) AS category,
    COUNT(r.review_score) AS total_reviews,
    ROUND(AVG(r.review_score), 2) AS average_rating
FROM order_reviews r
JOIN order_items oi
    ON r.order_id = oi.order_id
JOIN products p
    ON oi.product_id = p.product_id
LEFT JOIN product_category_translation t
    ON p.product_category_name = t.product_category_name
GROUP BY category
HAVING COUNT(r.review_score) >= 50
ORDER BY average_rating DESC
LIMIT 10;


-- ============================================================
-- ANALYSIS 20: REVENUE BY CUSTOMER STATE
-- Business Question: Which states generate the highest revenue?
-- ============================================================

SELECT
    c.customer_state,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(oi.price), 2) AS total_revenue
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered'
GROUP BY c.customer_state
ORDER BY total_revenue DESC
LIMIT 10;


-- ============================================================
-- END OF 20 BUSINESS ANALYSES
-- PROJECT COMPLETED BY D. SAI SRIRAM
-- ============================================================
