SELECT d.driver_id, d.name 
FROM drivers d 
LEFT JOIN orders o 
ON d.driver_id = o.driver_id 
WHERE o.order_id IS NULL;

SELECT m.item_id, m.name
FROM menu_items m
LEFT JOIN order_items o
ON m.item_id = o.item_id
WHERE o.order_id IS NULL;