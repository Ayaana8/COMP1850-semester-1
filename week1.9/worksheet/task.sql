.headers on
.mode column

-- add tasks below
-- sqlite3 database_file.db to open the database
-- .read sql_file.sql to run the queries

 --SELECT capacity FROM stations WHERE name = 'Briggate'

--SELECT year_added FROM bikes WHERE bike_id = 12

SELECT COUNT(*) FROM stations WHERE capacity < 12

--SELECT station_id FROM stations WHERE capacity = 16

--SELECT COUNT(*) FROM stations
