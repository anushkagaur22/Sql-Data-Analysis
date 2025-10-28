CREATE DATABASE midas_task4;
USE midas_task4;

CREATE TABLE orders (
  order_id INT PRIMARY KEY,
  customer_id INT,
  product_name VARCHAR(100),
  category VARCHAR(50),
  order_date DATE,
  quantity INT,
  price DECIMAL(10,2),
  profit DECIMAL(10,2)
);
SELECT * FROM orders LIMIT 10;
SELECT product_name, category, price
FROM orders
WHERE category = 'Electronics'
ORDER BY price DESC;
SELECT category,
       SUM(quantity) AS total_quantity,
       SUM(price * quantity) AS total_sales,
       AVG(profit) AS avg_profit
FROM orders
GROUP BY category;
SELECT c.customer_name, o.product_name, o.price
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id;
SELECT *
FROM orders
WHERE price > (
  SELECT AVG(price) FROM orders
);
CREATE VIEW category_summary AS
SELECT category, SUM(price * quantity) AS total_sales
FROM orders
GROUP BY category;
CREATE INDEX idx_category ON orders(category);


