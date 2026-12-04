-- W1

SELECT m.membership, count(*)
AS number_of_trips, round(sum(t.cost), 2)
AS total_cost
FROM trips t 
JOIN members m 
ON t.member_id = m.member_id
GROUP BY m.membership
ORDER BY number_of_trips DESC;

-- W2

SELECT m.first_name, m.last_name, COUNT(*)
AS number_of_trips
FROM trips t
JOIN members m 
ON t.member_id = m.member_id
GROUP BY m.member_id
HAVING number_of_trips > 10
ORDER by number_of_trips DESC, m.last_name ASC;

-- W3

SELECT t.trip_id, m.last_name, s.name, t.duration_mins
FROM trips t 
JOIN members m 
ON t.member_id = m.member_id
JOIN stations s 
ON t.start_station = s.station_id
GROUP BY t.trip_id
HAVING duration_mins > 60
ORDER BY duration_mins DESC;

-- W4

SELECT s.name, COUNT(*)
AS number_of_trips
FROM trips t 
JOIN stations s 
ON t.start_station = s.station_id
WHERE t.start_time LIKE '2026-11%'
GROUP BY s.name
HAVING number_of_trips > 5
ORDER BY number_of_trips DESC, s.name ASC;

-- W5

SELECT m.last_name, round(sum(t.cost), 2)
AS total_spent
FROM trips t 
JOIN members m 
ON t.member_id = m.member_id
JOIN bikes b 
ON t.bike_id = b.bike_id 
WHERE b.bike_type = 'electric'
GROUP BY m.last_name
HAVING total_spent > 50
ORDER BY total_spent DESC;