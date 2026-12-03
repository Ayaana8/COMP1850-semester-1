-- To un-comment the later tasks remove /* and */.


-- 1
SELECT o.restaurant_id, r.name
FROM orders o
JOIN restaurants r
  ON o.restaurant_id = r.restaurant_id;

-- both orders and restaurants have restaurant_id, so have to specify it is for the orders table


-- 2

SELECT o.order_id, d.name
FROM orders o
JOIN drivers d
  ON o.driver_id = d.driver_id
LIMIT 10;
-- the tables are being joined with different ids, have to change them both to driver_id

-- 3

SELECT o.order_id, c.name
FROM orders o
JOIN customers c
ON o.customer_id = c.customer_id
LIMIT 10;
-- The tables aren't being joined on anything, added the 'ON'


-- 4

SELECT o.order_id, m.name
FROM order_items o
JOIN menu_items m
  ON o.item_id = m.item_id;

-- The tables are being joined on different attributes, change to get from order_items so they share the same key, item_id

-- 5

SELECT r.name, COUNT(*)
FROM orders o
JOIN restaurants r
  ON o.restaurant_id = r.restaurant_id
GROUP BY r.name;

-- Not being grouped, group by restaurant names
  

