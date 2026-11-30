.headers on
.mode column

-- Question 1

SELECT cuisine, COUNT(*)
FROM restaurants
GROUP BY cuisine;

-- Question 2

SELECT restaurant_id, COUNT(item_id)
FROM menu_items
GROUP BY restaurant_id;

-- Question 3

SELECT restaurant_id, ROUND(AVG(price), 2)
AS average_price
FROM menu_items
GROUP BY restaurant_id;

-- Question 4

SELECT restaurant_id, COUNT(item_id)
AS number_items
FROM menu_items
GROUP BY restaurant_id
ORDER BY number_items DESC
LIMIT 1;

-- Question 5

SELECT status, COUNT(*)
AS number_orders
FROM orders
GROUP BY status;

-- Question 6

SELECT driver_id, COUNT(*)
AS number_orders
FROM orders
GROUP BY driver_id;

-- Question 7

SELECT restaurant_id, COUNT(*), COUNT(driver_id)
FROM orders
GROUP BY restaurant_id;