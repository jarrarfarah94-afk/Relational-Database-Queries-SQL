


-- 1) Display all customers
SELECT * FROM customers;



-- 2) Display products with a price greater than or equal to 50
SELECT * FROM products WHERE price >= 50;



-- 3) Display orders with customer names
SELECT customers.first_name, customers.last_name, orders.id 
FROM customers 
INNER JOIN orders ON customers.id = orders.customer_id;



-- 4) Calculate the total value of each order
SELECT orders_details.orders_id, SUM(orders_details.quantity * products.price) AS total_price 
FROM orders_details 
INNER JOIN products ON products.id = orders_details.product_id
GROUP BY orders_details.orders_id;



-- 5) Find the most sold product
SELECT products.product_name, SUM(orders_details.quantity) AS total_sold
FROM products
INNER JOIN orders_details ON products.id = orders_details.product_id
GROUP BY products.product_name
ORDER BY total_sold DESC
LIMIT 1;

-- 6) Number of orders per customer
SELECT customers.first_name, customers.last_name, COUNT(orders.id) AS total_orders
FROM customers
LEFT JOIN orders ON customers.id = orders.customer_id
GROUP BY customers.id;


-- 7) Top 3 customers by purchase amount
SELECT customers.first_name, customers.last_name, SUM(orders_details.quantity * products.price) AS total_spent
FROM customers
INNER JOIN orders ON customers.id = orders.customer_id
INNER JOIN orders_details ON orders.id = orders_details.orders_id
INNER JOIN products ON orders_details.product_id = products.id
GROUP BY customers.id
ORDER BY total_spent DESC
LIMIT 3;