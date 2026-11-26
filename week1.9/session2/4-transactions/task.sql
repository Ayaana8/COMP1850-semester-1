.headers on
.mode column

-- add tasks below
-- sqlite3 database_file.db to open the database
-- .read sql_file.sql to run the queries

BEGIN;
INSERT INTO orders(customer_id, restaurant_id) VALUES(12,3);

