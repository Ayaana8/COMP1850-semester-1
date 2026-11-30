SELECT COUNT(*) FROM restaurants;
SELECT MAX(price) FROM menu_items;
SELECT MIN(price) FROM menu_items;
SELECT ROUND(AVG(rating),2) AS avg_rating FROM reviews;
SELECT COUNT(*) FROM menu_items WHERE is_vegetarian = True;
SELECT SUM(delivery_fee) FROM orders;
SELECT COUNT(*) FROM orders WHERE order_time < '2026-12-01' and order_time > '2026-10-31';
SELECT COUNT(*), COUNT(phone) FROM customers