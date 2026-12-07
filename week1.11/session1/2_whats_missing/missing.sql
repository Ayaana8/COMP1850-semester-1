-- Email 3
-- Which customers haven't opened an Eat Points account? I'd like their names and email addresses so we can invite them.

SELECT c.name, c.email
FROM customers c
LEFT JOIN loyalty_accounts l
ON c.customer_id = l.customer_id
WHERE l.customer_id IS NULL;

-- Email 4
-- How many orders has each restaurant had? Please include restaurants with no orders at all, showing 0, and put the busiest first.

SELECT r.restaurant_id, r.name, COUNT(o.restaurant_id)
FROM restaurants r
LEFT JOIN orders o 
ON r.restaurant_id = o.restaurant_id
GROUP BY r.restaurant_id
ORDER BY COUNT(o.restaurant_id) DESC;

-- Email 5
/* Last week you checked whether every restaurant has at least one menu item. 
Can you show me every restaurant with its number of menu items, smallest first? A restaurant with no items should show 0. */

SELECT r.restaurant_id, r.name, COUNT(m.restaurant_id)
FROM restaurants r 
LEFT JOIN menu_items m
ON r.restaurant_id = m.restaurant_id
GROUP BY r.restaurant_id
ORDER BY COUNT(m.restaurant_id);