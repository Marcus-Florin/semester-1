-- W1

SELECT m.membership, COUNT(*) AS number_trips, ROUND(SUM(cost), 2) AS total_cost
FROM trips t
JOIN members m 
ON t.member_id = m.member_id
GROUP BY membership
ORDER BY number_trips DESC;

-- W2

-- W3

-- W4

-- W5