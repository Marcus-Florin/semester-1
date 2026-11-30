.headers on
.mode column

SELECT COUNT(*) as Cardinality FROM orders;

SELECT AVG(price) as average_price FROM menu_items;

SELECT ROUND(AVG(price), 2) AS average_price FROM menu_items;

-- Question 1

SELECT COUNT(*) as number_of_restaurants FROM restaurants;

-- Question 2

SELECT MIN(price) AS min_price FROM menu_items;

SELECT MAX(price) AS max_price FROM menu_items;

-- Question 3

SELECT ROUND(AVG(rating), 2) AS average_rating FROM reviews;

-- Question 4

SELECT COUNT(*) AS number_vegetarian FROM menu_items 
WHERE is_vegetarian = 1;

-- Question 5

SELECT SUM(delivery_fee) as total_delivery_fee FROM orders;

-- Question 6

SELECT COUNT(*) as november_orders FROM orders
WHERE order_time LIKE '2026-11%';

-- Question 7 -- Not all customers have a phone number on record

SELECT COUNT(*) FROM customers;
SELECT COUNT(phone) FROM customers;

-- Question 8

SELECT COUNT(DISTINCT cuisine) as number_cuisines FROM restaurants;