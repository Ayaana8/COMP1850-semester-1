.headers on
.mode column

-- add tasks below
-- sqlite3 database_file.db to open the database
-- .read sql_file.sql to run the queries

-- YOU SHOULD RUN ANY 'UPDATES' AS SELECTS FIRST - it's very easy to accidentally update more than you intended..

--SELECT name, cuisine FROM restaurants WHERE cuisine = 'italian';
--SELECT name, cuisine FROM restaurants WHERE cuisine = 'ITALIAN';
--UPDATE restaurants SET cuisine = 'Italian' WHERE cuisine = 'ITALIAN' OR cuisine = 'italian'

--SELECT postcode FROM customers WHERE postcode LIKE 
-- UPDATE customers SET postcode = UPPER(postcode)
UPDATE customers SET postcode = TRIM(postcode)