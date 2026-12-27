
-- =====================================================
-- PROJECT: OLIST E-COMMERCE DATA ANALYSIS
-- TOOL: MYSQL 8.0
-- AUTHOR: D. Sai Sriram
-- =====================================================

-- 1. Create and select database
CREATE DATABASE IF NOT EXISTS ecommerce_sql_project;

USE ecommerce_sql_project;


-- 2. Display all tables
SHOW TABLES;


-- 3. Check customers table structure
DESCRIBE customers;


-- 4. Check orders table structure
DESCRIBE orders;


-- 5. Check order_items table structure
DESCRIBE order_items;


-- 6. Check products table structure
DESCRIBE products;


-- 7. Check sellers table structure
DESCRIBE sellers;


-- 8. Check order_payments table structure
DESCRIBE order_payments;


-- 9. Check order_reviews table structure
DESCRIBE order_reviews;


-- 10. Check product_category_translation table structure
DESCRIBE product_category_translation;


-- 11. Count customers
SELECT COUNT(*) AS total_customers FROM customers;


-- 12. Count orders
SELECT COUNT(*) AS total_orders FROM orders;


-- 13. Count order items
SELECT COUNT(*) AS total_order_items FROM order_items;


-- 14. Count products
SELECT COUNT(*) AS total_products FROM products;


-- 15. Count sellers
SELECT COUNT(*) AS total_sellers FROM sellers;


-- 16. Count payments
SELECT COUNT(*) AS total_payments FROM order_payments;


-- 17. Count reviews
SELECT COUNT(*) AS total_reviews FROM order_reviews;


-- 18. Count product categories
SELECT COUNT(*) AS total_categories FROM product_category_translation;


-- =====================================================
-- END OF DATA EXPLORATION
-- =====================================================
