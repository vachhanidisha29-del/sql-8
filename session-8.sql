-- Q1. Create database, tables and insert records


CREATE DATABASE tiffin_service_db;

USE hrdb;

-- Create customers table
CREATE TABLE customers (
customer_id INT PRIMARY KEY,
customer_name VARCHAR(50),
area VARCHAR(50),
plan_type VARCHAR(30)
);

-- Create orders table
CREATE TABLE orders (
order_id INT PRIMARY KEY,
customer_id INT,
order_date DATE,
meal_type VARCHAR(30),
amount_inr INT,
FOREIGN KEY (customer_id)
REFERENCES customers(customer_id)
);

-- Insert 8 fictional customers
INSERT INTO customers
(customer_id, customer_name, area, plan_type)
VALUES
(1, 'Aarav Shah', 'Navrangpura', 'Monthly'),
(2, 'Priya Patel', 'Satellite', 'Weekly'),
(3, 'Rahul Mehta', 'Maninagar', 'Monthly'),
(4, 'Neha Joshi', 'Bopal', 'Daily'),
(5, 'Karan Desai', 'Vastrapur', 'Weekly'),
(6, 'Riya Shah', 'Thaltej', 'Monthly'),
(7, 'Amit Verma', 'Paldi', 'Daily'),
(8, 'Diya Mehta', 'Gota', 'Weekly');

-- Insert 20 orders placed by only 6 customers
INSERT INTO orders
(order_id, customer_id, order_date, meal_type, amount_inr)
VALUES
(101, 1, '2026-12-01', 'Lunch', 100),
(102, 1, '2026-12-02', 'Dinner', 120),
(103, 1, '2026-12-03', 'Lunch', 150),
(104, 2, '2026-12-01', 'Dinner', 90),
(105, 2, '2026-12-02', 'Lunch', 110),
(106, 2, '2026-12-03', 'Dinner', 130),
(107, 3, '2026-12-01', 'Lunch', 80),
(108, 3, '2026-12-02', 'Dinner', 100),
(109, 3, '2026-12-03', 'Lunch', 140),
(110, 3, '2026-12-04', 'Dinner', 160),
(111, 4, '2026-12-01', 'Lunch', 120),
(112, 4, '2026-12-02', 'Dinner', 150),
(113, 4, '2026-12-03', 'Lunch', 180),
(114, 5, '2026-12-01', 'Dinner', 70),
(115, 5, '2026-12-02', 'Lunch', 90),
(116, 5, '2026-12-03', 'Dinner', 110),
(117, 6, '2026-12-01', 'Lunch', 60),
(118, 6, '2026-12-02', 'Dinner', 80),
(119, 6, '2026-12-03', 'Lunch', 100),
(120, 6, '2026-12-04', 'Dinner', 130);


-- Q2. INNER JOIN – Display all orders with customer details


SELECT
c.customer_name,
c.area,
o.order_date,
o.meal_type,
o.amount_inr
FROM customers AS c
INNER JOIN orders AS o
ON c.customer_id = o.customer_id;

-- Q3. LEFT JOIN – Find customers who never ordered


SELECT
c.customer_name,
c.area
FROM customers AS c
LEFT JOIN orders AS o
ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;


-- Q4. RIGHT JOIN – Find customers who never ordered


SELECT
c.customer_name,
c.area
FROM orders AS o
RIGHT JOIN customers AS c
ON o.customer_id = c.customer_id
WHERE o.order_id IS NULL;


