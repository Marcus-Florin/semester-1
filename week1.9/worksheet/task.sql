.headers on
.mode column

-- add tasks below
-- sqlite3 database_file.db to open the database
-- .read sql_file.sql to run the queries

SELECT COUNT(*) as Cardinality FROM stations;

.schema members

.tables

SELECT name, capacity
FROM stations
WHERE name = 'Hyde Park Corner';

SELECT year_added
FROM bikes
WHERE bike_id = '5';

SELECT name, capacity
FROM stations
WHERE capacity > 16
ORDER BY capacity ASC;

SELECT name, capacity
FROM stations
WHERE capacity < 12;
