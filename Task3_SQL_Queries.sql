-- TASK 3: SQL FOR DATA ANALYSIS
-- Project: E-Commerce Sales Analysis (fictional practice dataset)

-- 1. SELECT
SELECT * FROM customers;

-- 2. WHERE
SELECT * FROM customers WHERE city = 'Bengaluru';

-- 3. ORDER BY
SELECT * FROM products ORDER BY unit_price DESC;

-- 4. GROUP BY
SELECT city, COUNT(*) AS customer_count
FROM customers GROUP BY city;

-- 5. Aggregate functions
SELECT SUM(unit_price) AS total_price, AVG(unit_price) AS average_price
FROM products;

-- 6. INNER JOIN
SELECT o.order_id, c.customer_name, o.order_date
FROM orders o INNER JOIN customers c ON o.customer_id = c.customer_id;

-- 7. LEFT JOIN
SELECT c.customer_name, o.order_id
FROM customers c LEFT JOIN orders o ON c.customer_id = o.customer_id;

-- 8. RIGHT JOIN (supported in SQLite 3.39+)
SELECT p.product_name, oi.order_id
FROM order_items oi RIGHT JOIN products p ON oi.product_id = p.product_id;

-- 9. Subquery
SELECT product_name, unit_price FROM products
WHERE unit_price > (SELECT AVG(unit_price) FROM products);

-- 10. SUM and GROUP BY: revenue by category
SELECT p.category, SUM(oi.quantity * p.unit_price) AS revenue
FROM order_items oi JOIN products p ON oi.product_id = p.product_id
GROUP BY p.category ORDER BY revenue DESC;

-- 11. Create a view
DROP VIEW IF EXISTS sales_analysis;
CREATE VIEW sales_analysis AS
SELECT o.order_id, c.customer_name, p.product_name,
       oi.quantity, p.unit_price, oi.quantity * p.unit_price AS revenue
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id;

SELECT * FROM sales_analysis;

-- 12. Create indexes
CREATE INDEX IF NOT EXISTS idx_orders_customer ON orders(customer_id);
CREATE INDEX IF NOT EXISTS idx_items_order ON order_items(order_id);
