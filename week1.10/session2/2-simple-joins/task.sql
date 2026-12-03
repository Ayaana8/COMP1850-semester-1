-- How many loyalty account holders are there in each tier? Show the tier and the count.
SELECT tier, COUNT(*) AS n
FROM loyalty_accounts
GROUP BY tier;
-- Show each order's ID next to the name of the restaurant it came from.
SELECT o.order_id, r.name as restaurant 
FROM orders o JOIN restaurants r
ON r.restaurant_id = o.restaurant_id
LIMIT 20;

-- Show each menu item's name next to its restaurant's name.
SELECT m.name as menu_item, r.name as restaurant
FROM menu_items m JOIN restaurants r 
ON m.restaurant_id = r.restaurant_id
LIMIT 20;

-- Show each loyalty account's tier next to the customer's name.
SELECT c.name, l.tier 
FROM loyalty_accounts l JOIN customers c
ON c.customer_id = l.customer_id
LIMIT 10;


-- List all orders from Italian restaurants, newest first.


-- Show every reward transaction with the reward's name instead of its ID.
SELECT r.name, l.order_id
FROM rewards r JOIN reward_transactions l
ON r.reward_id = l.reward_id
LIMIT 10; 

-- How many menu items does each restaurant offer? Show the restaurant's name.

SELECT r.name, COUNT(m.item_id) as n
FROM restaurants r JOIN menu_items m
ON r.restaurant_id = m.restaurant_id
GROUP BY r.name;

-- How many orders has each driver delivered? Show the driver's name, busiest first.

-- Which reward has been used the most? Show its name.

-- Challenge: What is the average rating of reviews for each restaurant? Show the restaurant's name, rounded to 1 decimal place.
