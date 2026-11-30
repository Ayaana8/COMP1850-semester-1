SELECT cuisine, COUNT(*) FROM restaurants GROUP BY cuisine;
SELECT restaurant_id, COUNT(*) FROM menu_items GROUP BY restaurant_id;
SELECT restaurant_id, ROUND(AVG(price),2) as avg_price FROM menu_items GROUP BY restaurant_id;
--
SELECT status, COUNT(*) FROM orders GROUP BY status;
