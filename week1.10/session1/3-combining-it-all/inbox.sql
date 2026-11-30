.headers on
.mode column

-- What is the average delivery fee across all our orders? Please round it to 2 decimal places.

SELECT ROUND(AVG(delivery_fee), 2)
AS average_fee
FROM orders;

-- How many customers do we have with no phone number on file?

SELECT COUNT(*)
AS no_phone
FROM customers
WHERE phone IS NULL;

-- How many restaurants do we have for each type of cuisine?

SELECT cuisine, COUNT(*)
AS number_restaurants
FROM restaurants
GROUP BY cuisine;

-- How many orders don't have a driver yet?

SELECT COUNT(*)
AS number_orders
FROM orders
WHERE driver_id IS NULL;