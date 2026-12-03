-- How many loyalty account holders are there in each tier? Show the tier and the count.

SELECT tier, COUNT(*)
AS account_holders
FROM loyalty_accounts
GROUP BY tier;

-- Show each order's ID next to the name of the restaurant it came from.

SELECT o.order_id, r.name
FROM restaurants r 
JOIN orders o
ON r.restaurant_id = o.restaurant_id;

-- Show each menu item's name next to its restaurant's name.

SELECT m.name, r.name
FROM menu_items m
JOIN restaurants r 
ON m.restaurant_id = r.restaurant_id;

-- Show each loyalty account's tier next to the customer's name.

SELECT c.name, l.tier
FROM customers c 
JOIN loyalty_accounts l 
ON c.customer_id = l.customer_id
ORDER BY l.tier;

-- List all orders from Italian restaurants, newest first.

SELECT o.order_id, o.order_time, r.cuisine
FROM orders o 
JOIN restaurants r 
ON o.restaurant_id = r.restaurant_id
WHERE r.cuisine = 'Italian'
ORDER BY o.order_time DESC;

-- Show every reward transaction with the reward's name instead of its ID.

SELECT r.name
FROM reward_transactions t 
JOIN rewards r 
on t.reward_id = r.reward_id;

-- How many menu items does each restaurant offer? Show the restaurant's name.

SELECT r.name, COUNT(*) 
AS no_menu_items
FROM menu_items m 
JOIN restaurants r 
ON m.restaurant_id = r.restaurant_id
GROUP BY r.name;

-- How many orders has each driver delivered? Show the driver's name, busiest first.

SELECT d.name, COUNT(*)
AS no_of_orders
FROM orders o 
JOIN drivers d 
ON o.driver_id = d.driver_id
GROUP BY d.name
ORDER BY no_of_orders DESC;

-- Which reward has been used the most? Show its name.

SELECT r.name, COUNT(*)
AS no_reward_uses
FROM reward_transactions t 
JOIN rewards r 
ON t.reward_id = r.reward_id
GROUP BY r.name
ORDER BY COUNT(*) DESC
LIMIT 1;

-- Challenge: What is the average rating of reviews for each restaurant? Show the restaurant's name, rounded to 1 decimal place.

SELECT rest.name, ROUND(AVG(rate.rating), 1)
AS average_rating
FROM reviews rate 
JOIN orders o 
ON rate.order_id = o.order_id
JOIN restaurants rest 
ON o.restaurant_id = rest.restaurant_id
GROUP BY rest.name;
